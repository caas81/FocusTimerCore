// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FocusTimerCore",
    products: [.library(name: "FocusTimerCore", targets: ["FocusTimerCore"])],
    targets: [
        .target(name: "FocusTimerCore"),
        .testTarget(name: "FocusTimerCoreTests", dependencies: ["FocusTimerCore"])
    ]
)
