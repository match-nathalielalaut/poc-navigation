import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
	name: "Design",
	options: .default(),
	packages: [.swiftLint],
	targets: Target.makeFrameworkTargets(
		name: "Design"
	)
)
