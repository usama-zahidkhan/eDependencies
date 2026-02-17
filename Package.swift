// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "eDependencies",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "eDependencies",
            type: .dynamic,
            targets: ["eDependencies"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", exact: "5.11.0"),
        .package(url: "https://github.com/krzyzanowskim/CryptoSwift.git", exact: "1.9.0"),
        .package(url: "https://github.com/hackiftekhar/IQKeyboardManager.git", exact: "6.5.16"),
        .package(url: "https://github.com/kishikawakatsumi/KeychainAccess.git", exact: "4.2.2"),
        .package(url: "https://github.com/onevcat/Kingfisher.git", exact: "8.6.2"),
        .package(url: "https://github.com/airbnb/lottie-ios.git", exact: "4.5.2"),
        .package(url: "https://github.com/qualtrics/qualtrics-digital-ios-sdk.git", exact: "2.34.0"),
        .package(url: "https://github.com/Swinject/Swinject.git", exact: "2.10.0"),
        .package(url: "https://github.com/tareksabry1337/TensorFlowLiteSwift.git", exact: "2.14.0")
    ],
    targets: [
        .target(
            name: "eDependencies",
            dependencies: [
                "Alamofire",
                "CryptoSwift",
                .product(name: "IQKeyboardManagerSwift", package: "IQKeyboardManager"),
                "KeychainAccess",
                "Kingfisher",
                .product(name: "Lottie", package: "lottie-ios"),
                .product(name: "Qualtrics", package: "qualtrics-digital-ios-sdk"),
                "Swinject",
                .product(name: "TensorFlowLiteSwift", package: "tensorflowliteswift")
            ]
        )
    ]
)
