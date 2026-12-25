// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nl-bwb",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NL BWB", targets: ["NL BWB"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/nl-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "NL BWB",
            dependencies: [
                .product(name: "NL", package: "nl-publications")
            ]
        ),
        .testTarget(
            name: "NL BWB Tests",
            dependencies: [.target(name: "NL BWB")]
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
