// swift-tools-version: 6.0
import PackageDescription

#if os(macOS)
let native = Target.binaryTarget(
    name: "OpenFoodBridgeFFI",
    url: "https://github.com/mehmetbahadirgungor/openfood-sdk/releases/download/v0.1.0/OpenFoodBridgeFFI-0.1.0.xcframework.zip",
    checksum: "eb12f1d42904e460c10121ea5e5c89a73fcc7d3f4b88f165f63509bc8d2aa5f4"
)
let linker: [LinkerSetting] = [.linkedFramework("Security"), .linkedFramework("CoreFoundation")]
#else
let native = Target.systemLibrary(name: "OpenFoodBridgeFFI", pkgConfig: "openfood-swift-core")
let linker: [LinkerSetting] = []
#endif

let package = Package(
    name: "openfood-swift",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [.library(name: "OpenFood", targets: ["OpenFood"])],
    targets: [
        native,
        .target(name: "OpenFoodBridge", dependencies: ["OpenFoodBridgeFFI"], linkerSettings: linker),
        .target(name: "OpenFood", dependencies: ["OpenFoodBridge"]),
    ]
)
