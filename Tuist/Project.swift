import ProjectDescription
import Foundation

// MARK: - Constants
extension Project {
    public enum Targets: String, CaseIterable {
        case core = "Core"
        case auth = "Auth"
        case DesignKit = "DesignKit"
        case Deteils = "Deteils"
        case http = "HTTP"
        case profile = "Profile"
        case main = "Main"
    }
    
    public enum Target {
        public static let movieHD = "movieHD"
    }
    
    public enum Bundle {
        public static let bundleId = "com.public.movieBD.movieHD"
    }
    
    public enum Constants {
        public static let minimalVersion = "17.0"
    }
    
    private enum SchemeName {
        static let production = "Production"
        static let staging = "Staging"
    }
    
    private enum ConfigurationName {
        static let stagingRelease = "Staging"
        static let stagingDebug = "Staging_Debug"
        static let productionRelease = "Production"
        static let productionDebug = "Production_Debug"
    }
    
    private enum Config {
        static let stagingRelease = "Configs/Staging Release.xcconfig"
        static let stagingDebug = "Configs/Staging Debug.xcconfig"
        static let productionRelease = "Configs/Production Release.xcconfig"
        static let productionDebug = "Configs/Production Debug.xcconfig"
    }
    
    public enum Dependency {
        public static let simpleKeychain = "SimpleKeychain"
    }
}

// MARK: - Schemes
extension Project {
    public static let schemes: [Scheme] = {
        return [staging, production]
    }()
    
    private static let staging: Scheme = {
        Scheme(
            name: SchemeName.staging,
            buildAction: .buildAction(targets: [
                .project(
                    path: .relativeToRoot(""),
                    target: Targets.movieHD
                )
            ]),
            runAction: .runAction(
                configuration: .configuration(ConfigurationName.stagingDebug),
                executable: .project(
                    path: .relativeToManifest(""),
                    target: Targets.movieHD
                )
            ),
            archiveAction: .archiveAction(
                configuration: .configuration(ConfigurationName.stagingRelease)
            ))
    }()
    
    private static let production: Scheme = {
        Scheme(
            name: SchemeName.production,
            buildAction: .buildAction(
                targets: [
                    .project(
                        path: .relativeToRoot(""),
                        target: Target.movieHD
                    )
                ]),
            runAction: .runAction(
                configuration: .configuration(ConfigurationName.productionDebug),
                executable: .project(path: .relativeToRoot(""), target: Target.movieHD)
            ),
            archiveAction: .archiveAction(
                configuration: .configuration(ConfigurationName.productionRelease)
            )
        )
    }()
}

// MARK: - Settings
public extension Project {
    enum SettingsType {
        case `default`
        case icon
        case dependencies
    }
    
    static let iconSettings: Settings = {
        .settings(configurations: settingsConfigurations(for: .icon))
    }()
    
    static let defaultSettings: Settings = {
        .settings(configurations: settingsConfigurations(for: .default))
    }()
    
    static let settingsForDependencies: Settings = {
        .settings(configurations: settingsConfigurations(for: .dependencies))
    }()
    

    static func settingsConfigurations(for type: SettingsType) -> [Configuration] {
        [
            Configuration.debug(
                name: .configuration(ConfigurationName.stagingDebug),
                settings: stagingDebugSettings(for: type),
                xcconfig: .relativeToRoot(Config.stagingDebug)),
            Configuration.debug(
                name: .configuration(ConfigurationName.stagingRelease),
                settings: stagingSettings(for: type),
                xcconfig: .relativeToRoot(Config.stagingRelease)),
            Configuration.release(
                name: .configuration(ConfigurationName.productionRelease),
                settings: productionSettings(for: type),
                xcconfig: .relativeToRoot(Config.productionRelease)),
            Configuration.release(
                name: .configuration(ConfigurationName.productionDebug),
                settings: debugSettings(for: type),
                xcconfig: .relativeToRoot(Config.productionDebug))
        ]
    }
}
