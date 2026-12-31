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
        .binaryTarget(name: "PAGAdSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.4.7.3/revisions/4dbd505384c34f3503408dcdf02340573d69d390d0c224aa5dba5226429a1701/PAGAdSDK.xcframework.zip", checksum: "4dbd505384c34f3503408dcdf02340573d69d390d0c224aa5dba5226429a1701"),
        .binaryTarget(name: "TikTokBusinessSDK", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.4.7.3/revisions/b9727dd3912732685392fec7d53a88c108c7267ded4fb41a9336b3229881f544/TikTokBusinessSDK.xcframework.zip", checksum: "b9727dd3912732685392fec7d53a88c108c7267ded4fb41a9336b3229881f544"),
        .binaryTarget(name: "PAGMediation", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.4.7.3/revisions/65bdbbb6a75173a53def063e9267776f48fb4f6376b0e74cd5d8a67e74749d4d/PAGMediation.xcframework.zip", checksum: "65bdbbb6a75173a53def063e9267776f48fb4f6376b0e74cd5d8a67e74749d4d"),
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
        .binaryTarget(name: "PAGMTestSuite", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/Ads-Global-M/8.4.7.3/revisions/4f9ae96fab9ea64756fae450ebd44795df925ae8ee26d6c90a31b35a4a97e7b0/PAGMTestSuite.xcframework.zip", checksum: "4f9ae96fab9ea64756fae450ebd44795df925ae8ee26d6c90a31b35a4a97e7b0"),
        .target(
            name: "MTestSuite",
            dependencies: [.target(name: "PAGMTestSuite")],
            resources: [.copy("PAGMTestSuite.bundle")],
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("UIKit"), .linkedFramework("CoreImage")]),
    ]
)
