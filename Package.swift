// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "prefetch",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
        // Vapor web framework
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        // Leaf templating (views)
        .package(url: "https://github.com/vapor/leaf.git", from: "4.3.0"),
    ],
    targets: [
        .executableTarget(
            name: "prefetch",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Leaf", package: "leaf"),
            ],
            path: "Sources/App"
        ),
        .testTarget(
            name: "prefetchTests",
            dependencies: [
                .target(name: "prefetch"),
                .product(name: "VaporTesting", package: "vapor"),
            ],
            path: "Tests"
        )
    ]
)
