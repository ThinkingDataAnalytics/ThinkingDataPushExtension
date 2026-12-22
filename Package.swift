// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "ThinkingDataPushExtension",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "ThinkingDataPushExtension",
            targets: ["ThinkingDataPushExtension", "ThinkingDataPushExtensionDependencies"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/ThinkingDataAnalytics/TDAnalyticsExtension.git",
            from: "1.1.5"
        )
    ],
    targets: [
        .binaryTarget(
            name: "ThinkingDataPushExtension",
            path: "ThinkingDataPushExtension/Classes/ThinkingDataPushExtension.xcframework"
        ),
        // A binary target cannot declare the static framework's transitive dependencies.
        .target(
            name: "ThinkingDataPushExtensionDependencies",
            dependencies: [
                .product(name: "ThinkingDataAnalyticsExtension", package: "TDAnalyticsExtension")
            ],
            linkerSettings: [.linkedFramework("UserNotifications")]
        )
    ]
)
