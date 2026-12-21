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
                    url: "https://github.com/shadhin-music/SpinMyGP-iOS_SPM/releases/download/1.0.2/SpinMyGP.xcframework.zip",
                    checksum: "9ffc7536ca24e58697ee1a641a20182992b5d6be18e916958d3823b6fcdb8dd9"
                )
            ]
        )

