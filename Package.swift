// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "guidance",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Guidance", targets: ["Guidance"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/logic", branch: "main"),
        .package(url: "https://github.com/rule-codes/predicate", branch: "main"),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
    ],
    targets: [
        .target(
            name: "Guidance",
            dependencies: [
                .product(name: "Logic", package: "logic"),
                .product(name: "Predicate", package: "predicate"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .testTarget(
            name: "Guidance Tests",
            dependencies: [
                .target(name: "Guidance"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "JSON", package: "json"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
