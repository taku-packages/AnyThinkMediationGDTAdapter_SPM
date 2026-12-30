// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "AnyThinkMediationGDTAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "AnyThinkMediationGDTAdapter",
            targets: ["AnyThinkMediationGDTAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/taku-packages/AnyThinkiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkGDTAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/AnyThink_Release/iosnetwork_2/AnyThinkGDTAdapter/4.16.20.2.0/AnyThinkGDTAdapter-4.16.20.2.0.zip",
            checksum: "TODO_CHECKSUM"
        ),
        .target(
            name: "AnyThinkMediationGDTAdapterTarget",
            dependencies: [
                "AnyThinkGDTAdapter",
                .product(name: "AnyThinkiOS", package: "AnyThinkiOS_SPM"),
                .product(name: "GDTMobSDK", package: "GDTMobSDK-Swift-Package")
            ],
            path: "Sources/AnyThinkMediationGDTAdapterTarget"
        )
    ]
)
