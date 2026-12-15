// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MiaoIsle",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "AITrafficLightCore",
            targets: ["AITrafficLightCore"]
        ),
        .executable(
            name: "MiaoIsle",
            targets: ["MiaoIsle"]
        )
    ],
    targets: [
        .target(
            name: "AITrafficLightCore",
            path: "Sources/AITrafficLightCore",
            linkerSettings: [
                .linkedLibrary("sqlite3")
            ]
        ),
        .executableTarget(
            name: "MiaoIsle",
            dependencies: ["AITrafficLightCore"],
            path: "Sources/AITrafficLightApp",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "AITrafficLightTests",
            dependencies: ["AITrafficLightCore"],
            path: "Tests/AITrafficLightTests"
        )
    ]
)
