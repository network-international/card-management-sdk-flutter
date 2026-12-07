// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "card_management_sdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "card-management-sdk", targets: ["card_management_sdk"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(
            url: "https://github.com/network-international/card-management-sdk-core.git",
            exact: "0.1.1"
        ),
    ],
    targets: [
        .target(
            name: "card_management_sdk",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "NICardManagementSDKCore", package: "card-management-sdk-core"),
            ],
            resources: [.process("PrivacyInfo.xcprivacy")]
        ),
    ]
)
