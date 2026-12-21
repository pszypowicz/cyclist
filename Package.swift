// swift-tools-version: 6.4
import PackageDescription

let swiftSettings: [SwiftSetting] = [
    // The app runs on the main thread: the event tap, the WindowServer and
    // AeroSpace callbacks, and the UI all deliver there. Code that runs on
    // SnapshotQueue is marked nonisolated.
    .defaultIsolation(MainActor.self),
]

let package = Package(
    name: "Cyclist",
    platforms: [.macOS(.v27)],
    targets: [
        .executableTarget(
            name: "Cyclist",
            path: "Sources/Cyclist",
            swiftSettings: swiftSettings,
            plugins: [.plugin(name: "BuildMetadata")]
        ),
        .plugin(
            name: "BuildMetadata",
            capability: .buildTool()
        ),
    ]
)
