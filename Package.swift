// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "skip-yaml",
    defaultLocalization: "en",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v9), .macCatalyst(.v16)],
    products: [
        .library(name: "SkipYAML", targets: ["SkipYAML"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-foundation.git", from: "1.0.0"),
    ],
    targets: [
    .target(name: "SkipYAML", dependencies: [.product(name: "SkipFoundation", package: "skip-foundation")], plugins: [.plugin(name: "skipstone", package: "skip")]),
    .testTarget(name: "SkipYAMLTests", dependencies: [
        "SkipYAML",
        .product(name: "SkipTest", package: "skip")
    ],
    resources: [.process("Resources")],
    plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)
