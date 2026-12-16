// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MyIDEAL",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "MyIDEAL", targets: ["MyIDEAL"]),
    ],
    dependencies: [
        .package(url: "https://github.com/auth0/Auth0.swift", from: "3.2.0"),
        .package(url: "https://github.com/airbnb/lottie-spm.git", from: "4.3.2"),
    ],
    targets: [
        .target(
            name: "MyIDEAL",
            dependencies: [
                .product(name: "Auth0", package: "Auth0.swift"),
                .product(name: "Lottie", package: "lottie-spm"),
            ],
            path: "Sources/MyIDEAL",
            resources: [
                .process("Icons.xcassets"),
                .process("Images.xcassets"),
                .process("Animations"),
                .process("PrivacyInfo.xcprivacy"),
            ]
        ),
    ]
)
