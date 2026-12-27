// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NotchKit", platforms: [.macOS(.v13)],
    products: [.library(name: "NotchKit", targets: ["NotchKit"]),
               .executable(name: "NotchDemo", targets: ["NotchDemo"])],
    targets: [.target(name: "NotchKit"),
              .executableTarget(name: "NotchDemo", dependencies: ["NotchKit"]),
              .testTarget(name: "NotchKitTests", dependencies: ["NotchKit"])]
)
