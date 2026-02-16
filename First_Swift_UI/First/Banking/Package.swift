// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Banking",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "Banking",
            targets: ["Banking"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Banking",
            dependencies: []),        
    ]
)
