# openfood-swift

Swift Package Manager remote distribution repository for `OpenFood` (`v0.1.0`) from [openfood-sdk](https://github.com/mehmetbahadirgungor/openfood-sdk).

## Installation (Apple platforms: macOS 13+ and iOS 16+)

```swift
dependencies: [
    .package(url: "https://github.com/mehmetbahadirgungor/openfood-swift.git", from: "0.1.0")
]
```

Add the product to your target dependencies:

```swift
dependencies: [
    .product(name: "OpenFood", package: "openfood-swift")
]
```

On Linux, install the Linux SwiftPM release archive (`openfood-swift-0.1.0.tar.gz`) with `PKG_CONFIG_PATH` configured as documented in [openfood-sdk](https://github.com/mehmetbahadirgungor/openfood-sdk).

## License

Dual-licensed under MIT (`LICENSE-MIT`) or Apache-2.0 (`LICENSE-APACHE`). Third-party dependency notices are included in `THIRD_PARTY_NOTICES.txt`.
