// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SwiftComponentDemo",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "SwiftComponentDemo", targets: ["SwiftComponentDemo"])
    ],
    targets: [
        .executableTarget(
            name: "SwiftComponentDemo",
            linkerSettings: [
                .linkedFramework("Charts")
            ]
        )
    ]
)
