// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-xml-schema-2",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "W3C XML Schema 2", targets: ["W3C XML Schema 2"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/w3c-xml-schema", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
    ],
    targets: [
        .target(
            name: "W3C XML Schema 2",
            dependencies: [
                .product(name: "W3C XML Schema", package: "w3c-xml-schema"),
                .product(name: "W3C XML", package: "w3c-xml"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
            ]
        ),
        .testTarget(
            name: "W3C XML Schema 2 Tests",
            dependencies: [
                .target(name: "W3C XML Schema 2"),
                .product(name: "W3C XML", package: "w3c-xml"),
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
