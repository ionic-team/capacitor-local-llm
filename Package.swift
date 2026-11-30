// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "CapacitorLocalLlm",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorLocalLlm",
            targets: ["LocalLLMPlugin"])
    ],
    dependencies: [
        .package(name: "capacitor-ios", path: "example-app/node_modules/@capacitor/ios")
    ],
    targets: [
        .target(
            name: "LocalLLMPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-ios")
            ],
            path: "ios/Sources/LocalLLMPlugin"),
        .testTarget(
            name: "LocalLLMPluginTests",
            dependencies: ["LocalLLMPlugin"],
            path: "ios/Tests/LocalLLMPluginTests")
    ]
)
