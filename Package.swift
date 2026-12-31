// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "AdsGlobalMPackage",
    defaultLocalization: "en",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PangleSDK", targets: ["PangleSDK"]),
        .library(name: "Mediation", targets: ["PangleSDK", "Mediation"]),
        .library(name: "TikTokBusinessSDK", targets: ["TikTokBusinessSDK", "TikTokBusinessSDKSupport"]),
        .library(name: "MTestSuite", targets: ["PangleSDK", "Mediation", "PAGMTestSuite", "MTestSuite"]),
    ],
    targets: [
        .binaryTarget(name: "PAGAdSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.6.6.2/revisions/ff1b9539e47b0c4a44d18f9d13e42537526df9999b2fea792ccce9211784e99c/PAGAdSDK.xcframework.zip", checksum: "ff1b9539e47b0c4a44d18f9d13e42537526df9999b2fea792ccce9211784e99c"),
        .binaryTarget(name: "TikTokBusinessSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.6.6.2/revisions/31d36a1b5c680fa6cb130f54c2c5e5cfa7fd588acd49cacddca5219a93009df5/TikTokBusinessSDK.xcframework.zip", checksum: "31d36a1b5c680fa6cb130f54c2c5e5cfa7fd588acd49cacddca5219a93009df5"),
        .binaryTarget(name: "PAGMediation", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.6.6.2/revisions/33c3c089247df6739e026e41ad15496ea41135d1248c95f77e2cc4eacba33ea9/PAGMediation.xcframework.zip", checksum: "33c3c089247df6739e026e41ad15496ea41135d1248c95f77e2cc4eacba33ea9"),
        .target(
            name: "Mediation",
            dependencies: [.target(name: "PAGMediation")]),
        .target(
            name: "TikTokBusinessSDKSupport",
            dependencies: [.target(name: "TikTokBusinessSDK")],
            path: "Sources/TikTokBusinessSDK",
            resources: [.copy("TikTokBusinessSDK.bundle")],
            linkerSettings: [.linkedLibrary("z"), .linkedLibrary("sqlite3")]),
        .target(
            name: "PangleSDK",
            dependencies: [.target(name: "PAGAdSDK")],
            resources: [.copy("PAGAdSDK.bundle")],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("WebKit"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("AdSupport"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("StoreKit"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("Accelerate" ),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("JavaScriptCore"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("Security"),
                .linkedFramework("DeviceCheck"),
                .linkedFramework("CoreML"),
                .linkedFramework("AppTrackingTransparency"),
                .linkedLibrary("z"),
                .linkedLibrary("resolv"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("bz2"),
                .linkedLibrary("xml2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("c++abi"),
                .linkedLibrary("c++"),
            ]),
        .binaryTarget(name: "PAGMTestSuite", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.6.6.2/revisions/d9038f67a3269daeeccbbb6c6db5253527717ae987675e03ad0beb6f5971ec91/PAGMTestSuite.xcframework.zip", checksum: "d9038f67a3269daeeccbbb6c6db5253527717ae987675e03ad0beb6f5971ec91"),
        .target(
            name: "MTestSuite",
            dependencies: [.target(name: "PAGMTestSuite")],
            resources: [.copy("PAGMTestSuite.bundle")],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("UIKit"), .linkedFramework("CoreImage")]),
    ]
)
