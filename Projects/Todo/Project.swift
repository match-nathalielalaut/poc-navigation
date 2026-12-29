import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
	name: "Todo",
	options: .default(),
	packages: [.swiftLint],
	targets: Target.makeFrameworkTargets(
		name: "Todo"
	)
)
