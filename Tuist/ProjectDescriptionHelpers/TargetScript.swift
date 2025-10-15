import ProjectDescription

public extension TargetScript {
    static func swiftlint(path: String = "Sources") -> TargetScript {
        .pre(script: "swiftlint --path $PWD/\(path)/ --fix", name: "Swiftlint")
    }
}
