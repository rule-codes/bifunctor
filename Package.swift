// swift-tools-version: 6.4

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "bifunctor",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Bifunctor",
            targets: ["Bifunctor"]
        ),
        .library(name: "Bifunctor Macro", targets: ["Bifunctor Macro"]),
    ],
    traits: [
        .trait(name: "BifunctorMacro", description: "Bifunctor Macro and the dependencies only it needs")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/algebra", branch: "main", traits: [.defaults, "Syntax"]),

        .package(
            url: "https://github.com/rule-codes/pair",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/either",
            branch: "main"
        ),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "604.0.0"..<"605.0.0"),
    ],
    targets: [
        .target(
            name: "Bifunctor",
            dependencies: [
                .product(name: "Pair", package: "pair"),
                .product(name: "Either", package: "either"),
            ]
        ),
        .testTarget(
            name: "Bifunctor Tests",
            dependencies: [
                .target(name: "Bifunctor"),
                .product(name: "Pair", package: "pair"),
                .product(name: "Either", package: "either"),
            ]
        ),
        .macro(
            name: "Bifunctor Macro Plugin",
            dependencies: [
                .product(name: "Algebra Shape Syntax", package: "algebra", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftSyntax", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
            ]
        ),
        .target(
            name: "Bifunctor Macro",
            dependencies: [.target(name: "Bifunctor Macro Plugin")]
        ),
        .testTarget(
            name: "Bifunctor Macro Tests",
            dependencies: [.target(name: "Bifunctor Macro")]
        ),
        .testTarget(
            name: "Bifunctor Macro Plugin Tests",
            dependencies: [
                .target(name: "Bifunctor Macro Plugin"),
                .product(name: "SwiftSyntax", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
                .product(name: "SwiftSyntaxMacroExpansion", package: "swift-syntax", condition: .when(traits: ["BifunctorMacro"])),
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
