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
        .binaryTarget(name: "PAGAdSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.7/revisions/5dcae8e35410bad9f2b75f477a0c2013366b5951e707453f24b3e8f661033d2a/PAGAdSDK.xcframework.zip", checksum: "5dcae8e35410bad9f2b75f477a0c2013366b5951e707453f24b3e8f661033d2a"),
        .binaryTarget(name: "TikTokBusinessSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.7/revisions/1e3803da2b7594a42eb38865fa79d4c3c5a797f37c713497cda256e0fcc4587b/TikTokBusinessSDK.xcframework.zip", checksum: "1e3803da2b7594a42eb38865fa79d4c3c5a797f37c713497cda256e0fcc4587b"),
        .binaryTarget(name: "PAGMediation", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.7/revisions/559afd1f2e170523bb9c85e6c5c98b8384750fce036fcdf3f66bada9ff2cbd72/PAGMediation.xcframework.zip", checksum: "559afd1f2e170523bb9c85e6c5c98b8384750fce036fcdf3f66bada9ff2cbd72"),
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
        .binaryTarget(name: "PAGMTestSuite", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.7/revisions/e60891964b2ffd96ad50ab40b175fc3467e07430abe4afff63c48f5aa756f7ea/PAGMTestSuite.xcframework.zip", checksum: "e60891964b2ffd96ad50ab40b175fc3467e07430abe4afff63c48f5aa756f7ea"),
        .target(
            name: "MTestSuite",
            dependencies: [.target(name: "PAGMTestSuite")],
            resources: [.copy("PAGMTestSuite.bundle")],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("UIKit"), .linkedFramework("CoreImage")]),
    ]
)
