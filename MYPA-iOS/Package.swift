// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "MYPA",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "MYPA",
            targets: ["MYPA"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "MYPA",
            dependencies: [])
    ]
)
