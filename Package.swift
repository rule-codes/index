// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "index",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Index", targets: ["Index"]),

        .library(name: "Index Foundation Integration", targets: ["Index Foundation Integration"]),
        .library(name: "Index Test Support", targets: ["Index Test Support"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Index",
            dependencies: [
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Index"
        ),

        .target(
            name: "Index Foundation Integration",
            dependencies: [
                .target(name: "Index")
            ],
            path: "Sources/Index Foundation Integration"
        ),
        .target(
            name: "Index Test Support",
            dependencies: [
                .target(name: "Index")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Index Tests",
            dependencies: [
                .target(name: "Index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Index Test Support"),
            ],
            path: "Tests/Index Tests"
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
