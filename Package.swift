// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "GoldenPath",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2),
    ],
    products: [
        .library(
            name: "GoldenPath",
            targets: ["GoldenPath"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-network.git", from: "1.0.0"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-flags.git", from: "1.0.0"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-a11y.git", branch: "main"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-strings.git", branch: "main"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-bench.git", from: "1.0.0"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-devmenu.git", branch: "main"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-core.git", branch: "main"),
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-macros.git", branch: "main"),
    ],
    targets: [
        .target(
            name: "GoldenPath",
            dependencies: [
                .product(name: "AnvilNetwork", package: "swiftanvil-anvil-network"),
                .product(name: "AnvilFlags", package: "swiftanvil-anvil-flags"),
                .product(name: "A11yIdentifiers", package: "swiftanvil-anvil-a11y"),
                .product(name: "AppStrings", package: "swiftanvil-anvil-strings"),
                .product(name: "BenchmarkKit", package: "swiftanvil-anvil-bench"),
                .product(name: "AnvilDevMenu", package: "swiftanvil-anvil-devmenu"),
                .product(name: "AnvilCore", package: "swiftanvil-anvil-core"),
                .product(name: "AnvilMacros", package: "swiftanvil-anvil-macros"),
            ]
        ),
        .testTarget(
            name: "GoldenPathTests",
            dependencies: ["GoldenPath"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
