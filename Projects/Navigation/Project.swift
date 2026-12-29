import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
	name: "Navigation",
	options: .default(),
	packages: [.swiftLint, .mockable],
	targets: Target.makeFrameworkTargets(
		name: "Navigation",
		hasTests: true,
		enableMocking: true
	)
)
