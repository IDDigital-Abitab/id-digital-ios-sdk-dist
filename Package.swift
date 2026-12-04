// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IDDigitalSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "IDDigitalSDK",
            targets: ["IDDigitalSDKWrapper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/hmlongco/Factory", from: "2.5.3"),
        .package(url: "https://github.com/aws-amplify/amplify-swift", from: "2.51.0"),
        .package(url: "https://github.com/aws-amplify/amplify-ui-swift-liveness", from: "1.4.2"),
        .package(url: "https://github.com/airbnb/lottie-spm.git", exact: "4.5.2")
    ],
    targets: [
        .binaryTarget(
            name: "IDDigitalSDK",
            path: "IDDigitalSDK.xcframework"
        ),
        .target(
            name: "IDDigitalSDKWrapper",
            dependencies: [
                "IDDigitalSDK",
                .product(name: "FactoryKit", package: "Factory"),
                .product(name: "Amplify", package: "amplify-swift"),
                .product(name: "AWSCognitoAuthPlugin", package: "amplify-swift"),
                .product(name: "FaceLiveness", package: "amplify-ui-swift-liveness"),
                .product(name: "Lottie", package: "lottie-spm")
            ],
            path: "Sources/IDDigitalSDKWrapper"
        )
    ]
)
