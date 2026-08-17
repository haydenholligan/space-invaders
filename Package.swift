// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SpaceInvaders",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(
          url: "https://github.com/SwiftTUI/swift-tui",
            .upToNextMinor(from: "0.9.1")
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "SpaceInvaders",
            dependencies: [
                .product(name: "SwiftTUI", package: "swift-tui")
            ]
        ),
        .testTarget(
            name: "SpaceInvadersTests",
            dependencies: ["SpaceInvaders"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
