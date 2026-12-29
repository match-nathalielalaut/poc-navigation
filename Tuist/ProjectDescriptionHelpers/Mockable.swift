import ProjectDescription

extension Package {
	/// Declared as an Xcode package, like the SwiftLint plugin, so that a clone opens without running Tuist.
	public static let mockable = Package.package(
		url: "https://github.com/Kolos65/Mockable",
		from: "0.6.2"
	)
}

extension TargetDependency {
	public static let mockable = TargetDependency.package(product: "Mockable")
}
