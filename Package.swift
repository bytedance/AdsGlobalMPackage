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
        .binaryTarget(name: "PAGAdSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.9/revisions/17be27a2171211690ff1fae42c2d9f1079d7cb9f176495581e6e585d523d7a62/PAGAdSDK.xcframework.zip", checksum: "17be27a2171211690ff1fae42c2d9f1079d7cb9f176495581e6e585d523d7a62"),
        .binaryTarget(name: "TikTokBusinessSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.9/revisions/bd9d1ae505d2a2fd6cd3a9a3decf6b87fa90e3c21b20a8c362027e63c4e52823/TikTokBusinessSDK.xcframework.zip", checksum: "bd9d1ae505d2a2fd6cd3a9a3decf6b87fa90e3c21b20a8c362027e63c4e52823"),
        .binaryTarget(name: "PAGMediation", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.9/revisions/d4b6af1802a8e58367c637dccda9804255d970a673b61e57d1f2390c493142df/PAGMediation.xcframework.zip", checksum: "d4b6af1802a8e58367c637dccda9804255d970a673b61e57d1f2390c493142df"),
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
        .binaryTarget(name: "PAGMTestSuite", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.2.7.9/revisions/ac24e41cb4eee45acb116aa84a6a857370177f093f8c08b08f28de6469d171b0/PAGMTestSuite.xcframework.zip", checksum: "ac24e41cb4eee45acb116aa84a6a857370177f093f8c08b08f28de6469d171b0"),
        .target(
            name: "MTestSuite",
            dependencies: [.target(name: "PAGMTestSuite")],
            resources: [.copy("PAGMTestSuite.bundle")],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("UIKit"), .linkedFramework("CoreImage")]),
    ]
)
