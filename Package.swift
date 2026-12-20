// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SpinMyGP",

    platforms: [
        .iOS(.v15),
        .macOS(.v10_15)
    ],

    products: [
            .library(
                name: "SpinMyGP",
                targets: ["SpinMyGPWrapper"]
            )
        ],

        dependencies: [
            .package(
                url: "https://github.com/SnapKit/SnapKit.git",
                from: "6.0.0"
            ),
            .package(
                url: "https://github.com/airbnb/lottie-spm.git",
                from: "4.6.1"
            )
        ],

        targets: [
            .target(
                name: "SpinMyGPWrapper",
                dependencies: [
                    "SpinMyGP",
                    .product(name: "SnapKit", package: "SnapKit"),
                    .product(name: "Lottie", package: "lottie-spm")
                ],
                path: "Sources/SpinMyGP"
            ),
            
                .binaryTarget(
                    name: "SpinMyGP",
                    url: "https://github.com/shadhin-music/SpinMyGP-iOS_SPM/releases/download/1.0.1/SpinMyGP.xcframework.zip",
                    checksum: "69dc46ed2bfa071c76a81805b099d19149d75d0d45cc90b23a9d2b054ba1c05b"
                )
            ]
        )

