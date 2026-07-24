// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SwiftComponentGallery",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "SwiftComponentGallery", targets: ["SwiftComponentGallery"])
    ],
    targets: [
        .executableTarget(name: "SwiftComponentGallery")
    ]
)
