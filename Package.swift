// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "Volt",
    platforms: [.iOS(.v13), .macOS(.v10_15), .tvOS(.v13), .watchOS(.v6), .visionOS(.v1)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Volt",
            targets: ["Volt"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "602.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Volt",
            dependencies: [
                "VoltMacros"
            ]
        ),

        .testTarget(
            name: "VoltTests",
            dependencies: ["Volt"]
        ),

        // Macro implementation that performs the source transformation of a macro.
        .macro(
            name: "VoltMacros",
            dependencies: [
               .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
               .product(name: "SwiftCompilerPlugin", package: "swift-syntax")
           ]
        ),

        // A test target used to develop the macro implementation.
        .testTarget(
            name: "VoltMacrosTest",
            dependencies: [
                "VoltMacros",
                .product(name: "SwiftSyntaxMacrosTestSupport", package: "swift-syntax"),
            ]
        ),
    ]
)
