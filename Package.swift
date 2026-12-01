// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorBackgroundTask",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorBackgroundTask",
            targets: ["BackgroundTaskPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "BackgroundTaskPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/BackgroundTaskPlugin"),
        .testTarget(
            name: "BackgroundTaskPluginTests",
            dependencies: ["BackgroundTaskPlugin"],
            path: "ios/Tests/BackgroundTaskPluginTests")
    ]
)
