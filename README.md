# PangleM iOS SDK

PangleM iOS SDK package for Swift Package Manager.

## Integration

Enable `-ObjC` in the app target: Build Settings -> Other Linker Flags -> add `-ObjC`.

### Add the package in Xcode

Choose File -> Add Package Dependencies... and enter:

```text
git@github.com:bytedance/AdsGlobalMPackage.git
```

Select an available tag. The following examples illustrate version syntax; they do not assert that a tag has been published.

Binary version `8.4.5.0` maps to SPM tag `8.4.5-release.0`.

Choose the product `Mediation`.

Mediation release lines generally start at `x.y.5.0`; the example above follows that convention.

- `PangleSDK`: the shared Pangle ADN entry point; it does not include TikTokBusinessSDK.
- `Mediation`: Pangle ADN and Mediation; it does not include TikTokBusinessSDK.
- `MTestSuite`: optional TestSuite; use `import PAGMTestSuite` and its existing API. Resource setup is automatic.

Version range examples:

- Up to Next Major Version: `"8.4.5-release.0"..<"9.0.0"`
- Up to Next Minor Version: `"8.4.5-release.0"..<"8.5.0"`

The mirror/bridge workflow uses `PangleSDK` to share one ADN binary. Selecting this product alone does not override another package's standalone ADN dependency.


TikTokBusinessSDK is also available as a standalone product. Select `TikTokBusinessSDK` and use `import TikTokBusinessSDK` when needed.
Selecting TikTokBusinessSDK alone does not link Pangle.

PangleSDK, Mediation and MTestSuite do not include TikTokBusinessSDK; select its product separately when needed.

### Add the package in Package.swift

```swift
dependencies: [
    .package(url: "git@github.com:bytedance/AdsGlobalMPackage.git", exact: "8.4.5-release.0")
]

targets: [
    .target(
        name: "YourTarget",
        dependencies: [.product(name: "Mediation", package: "adsglobalmpackage")]
    )
]
```

Import the SDK modules:

```swift
import PAGAdSDK
import PAGMediation
```

For the full integration guide, see the [official Pangle documentation](https://www.pangleglobal.com/integration/integrate-pangle-sdk-for-ios).
