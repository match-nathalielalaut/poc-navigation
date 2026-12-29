import ProjectDescription

extension Package {
	/// Build tool plugin. Tuist cannot map plugins through `Tuist/Package.swift`, so each project declares it.
	public static let swiftLint = Package.package(
		url: "https://github.com/SimplyDanny/SwiftLintPlugins",
		from: "0.65.1"
	)
}

extension TargetDependency {
	public static let swiftLintPlugin = TargetDependency.package(
		product: "SwiftLintBuildToolPlugin",
		type: .plugin
	)
}
