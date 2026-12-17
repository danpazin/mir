// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "Mir",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
        .visionOS(.v27),
        .tvOS(.v27)
    ],
    products: [
        .library(
            name: "Mir",
            targets: ["Mir"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-docc-plugin.git", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "Mir",
            dependencies: ["MirSharedTypes"],
            resources: [.process("Shaders")]
        ),
        .target(name: "MirSharedTypes"),
        .testTarget(
            name: "MirTests",
            dependencies: ["Mir"]
        ),
    ]
)
