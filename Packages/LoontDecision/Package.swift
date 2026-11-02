// swift-tools-version: 6.0
// LoontDecision: the verdict logic, as a pure Swift package.
// No Apple-only imports, no Foundation in the library, so it builds on Linux
// and can be ported to another platform against the same golden cases.
import PackageDescription

let package = Package(
    name: "LoontDecision",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "LoontDecision", targets: ["LoontDecision"])
    ],
    targets: [
        .target(
            name: "LoontDecision",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "LoontDecisionTests",
            dependencies: ["LoontDecision"],
            resources: [.copy("../../Contract/golden")],
            swiftSettings: [.swiftLanguageMode(.v6)]
        )
    ]
)
