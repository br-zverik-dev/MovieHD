import ProjectDescription
import ProjectDescriptionHelpers

private enum DependencyList {
    static let simpleKeychain: Package = .remote(
        url: "https://github.com/SnapKit/SnapKit",
        requirement: .upToNextMajor(from: "5.6.0"))
}

private let spmDependencies = SwiftPackageManagerDependencies([
    DependencyList.simpleKeychain
    ],
    baseSettings: Project.settingsForDependencies
)

let dependencies = Dependencies(
    swiftPackageManager: spmDependencies,
    platforms: [.iOS]
)
