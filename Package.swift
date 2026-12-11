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
        .binaryTarget(name: "PAGAdSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.5.6.6/revisions/3eb638f38afd05fb6758165af2ca1d9a75a13c03a949d2b6cd182e738f962a44/PAGAdSDK.xcframework.zip", checksum: "3eb638f38afd05fb6758165af2ca1d9a75a13c03a949d2b6cd182e738f962a44"),
        .binaryTarget(name: "TikTokBusinessSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.5.6.6/revisions/ec57746e8441b09d17a8a24b27777f7cbdb40652d370ec934fc98713c6a445f0/TikTokBusinessSDK.xcframework.zip", checksum: "ec57746e8441b09d17a8a24b27777f7cbdb40652d370ec934fc98713c6a445f0"),
        .binaryTarget(name: "PAGMediation", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.5.6.6/revisions/356c95cfa8c8e74970a6819eb5271075861c38bb010b4751a504c9007cdf8c41/PAGMediation.xcframework.zip", checksum: "356c95cfa8c8e74970a6819eb5271075861c38bb010b4751a504c9007cdf8c41"),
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
        .binaryTarget(name: "PAGMTestSuite", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.5.6.6/revisions/9cbe95de6c1e52cf6abd9c1023066a15ce74082d5f20bb5b8698997989a5bea9/PAGMTestSuite.xcframework.zip", checksum: "9cbe95de6c1e52cf6abd9c1023066a15ce74082d5f20bb5b8698997989a5bea9"),
        .target(
            name: "MTestSuite",
            dependencies: [.target(name: "PAGMTestSuite")],
            resources: [.copy("PAGMTestSuite.bundle")],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("UIKit"), .linkedFramework("CoreImage")]),
    ]
)
