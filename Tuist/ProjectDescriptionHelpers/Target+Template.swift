import ProjectDescription

extension Target {
	public static func makeFrameworkTargets(
		name: String,
		defaultIsolation: DefaultActorIsolation = .mainActor,
		hasTests: Bool = false,
		enableMocking: Bool = false
	) -> [Target] {
		let mockingDependencies: [TargetDependency] = enableMocking ? [.mockable] : []

		let sources = Target.target(
			name: name,
			destinations: .iOS,
			product: .framework,
			bundleId: "io.tuist.\(name)",
			deploymentTargets: .iOS("17.0"),
			infoPlist: .default,
			sources: [
				.glob("Sources/**", excluding: ["Sources/**/*Tests.swift"])
			],
			dependencies: mockingDependencies + [.swiftLintPlugin],
			settings: Settings.applying(
				.sources(defaultIsolation: defaultIsolation, internalImportsByDefault: true),
				enableMocking: enableMocking
			))

		guard hasTests else {
			return [sources]
		}

		let testTarget = Target.target(
			name: "\(name)Tests",
			destinations: .iOS,
			product: .unitTests,
			bundleId: "io.tuist.\(name)Tests",
			deploymentTargets: .iOS("17.0"),
			infoPlist: .default,
			sources: ["Sources/**/*Tests.swift"],
			dependencies: [.target(name: name)] + mockingDependencies + [.swiftLintPlugin],
			settings: Settings.applying(.tests, enableMocking: enableMocking))

		return [sources, testTarget]
	}
}
