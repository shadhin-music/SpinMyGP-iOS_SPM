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
                    url: "https://github.com/shadhin-music/SpinMyGP-iOS_SPM/releases/download/1.1.0/SpinMyGP.xcframework.zip",
                    checksum: "85e78185cb4f22e1d34a8559cef01497fd0820bc7ec918b23d001bab355bc923"
                )
            ]
        )

