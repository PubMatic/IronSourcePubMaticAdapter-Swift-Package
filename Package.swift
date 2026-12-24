// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "IronSourcePubMaticAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "IronSourcePubMaticAdapter",
            targets: ["IronSourcePubMaticAdapterTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/PubMatic/OpenWrapSDK-Swift-Package",
            from: "5.6.0"
        ),
        .package(
            url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package",
            from: "9.3.0"
        )
    ],
    targets: [
        .target(
            name: "IronSourcePubMaticAdapterTarget",
            dependencies: [
                .target(name: "IronSourcePubMaticAdapter"),
                .product(name: "OpenWrapSDK", package: "OpenWrapSDK-Swift-Package"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package")
            ],
            path: "IronSourcePubMaticAdapterTarget"
        ),
        .binaryTarget(
            name: "IronSourcePubMaticAdapter",
            url: "https://repo.pubmatic.com/repository/public-repos/ios/openwrap-adapter-iron-source/3.1.0/openwrap-adapter-iron-source-3.1.0.zip",
            checksum: "fc808d94f1b9b060d7785f0b66f8a361febd1e7b459831eebf64c401a9b101da"
        )
    ]
)
