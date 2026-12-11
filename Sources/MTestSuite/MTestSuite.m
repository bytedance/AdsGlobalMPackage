#import "MTestSuite.h"
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import "resource_bundle_accessor.h"

typedef UIImage * _Nullable (*PAGMImageWithNameImplementation)(id _Nonnull, SEL _Nonnull, NSString * _Nullable);
static PAGMImageWithNameImplementation PAGMOriginalImageWithName;

static UIImage *PAGMImageWithSwiftPackageResources(id imageToolsClass, SEL selector, NSString *name) {
    UIImage *image = PAGMOriginalImageWithName(imageToolsClass, selector, name);
    if (image || name.length == 0) {
        return image;
    }
    NSURL *bundleURL = [SWIFTPM_MODULE_BUNDLE URLForResource:@"PAGMTestSuite" withExtension:@"bundle"];
    if (!bundleURL) {
        return nil;
    }
    NSString *assetName = [name hasPrefix:@"abuv_"] ? name : [@"abuv_" stringByAppendingString:name];
    return [UIImage imageNamed:assetName
                      inBundle:[NSBundle bundleWithURL:bundleURL]
 compatibleWithTraitCollection:nil];
}

// Older TestSuite binaries look beside their class bundle. Keep that lookup and
// add a fallback for the resource bundle owned by this SwiftPM carrier target.
__attribute__((constructor)) static void PAGMInstallTestSuiteResourceFallback(void) {
    Class imageToolsClass = NSClassFromString(@"PAGMVisualLocalImageTools");
    Method imageMethod = class_getClassMethod(imageToolsClass, sel_registerName("imageWithName:"));
    if (!imageMethod || method_getNumberOfArguments(imageMethod) != 3) {
        return;
    }
    PAGMOriginalImageWithName = (PAGMImageWithNameImplementation)method_getImplementation(imageMethod);
    method_setImplementation(imageMethod, (IMP)PAGMImageWithSwiftPackageResources);
}
