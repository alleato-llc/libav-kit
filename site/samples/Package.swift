// swift-tools-version: 6.2
import PackageDescription

// Makes the numbers on the landing page with LibAVKit itself. See ../README.md.
let package = Package(
    name: "samples",
    platforms: [.macOS("14.4")],
    dependencies: [.package(name: "libav-kit", path: "../..")],
    targets: [
        .executableTarget(name: "samples", dependencies: [.product(name: "LibAVKit", package: "libav-kit")]),
    ]
)
