import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
	name: "App",
	options: .default(),
	packages: [.swiftLint],
	targets: [
		.target(
			name: "App",
			destinations: .iOS,
			product: .app,
			bundleId: "io.tuist.App",
			deploymentTargets: .iOS("17.0"),
			infoPlist: .extendingDefault(
				with: [
					"UILaunchScreen": [
						"UIColorName": "",
						"UIImageName": ""
					]
				]
			),
			sources: [
				"Sources/**"
			],
			resources: [
				"Resources/**"
			],
			dependencies: [
				.project(target: "Navigation", path: "../Navigation"),
				.project(target: "Design", path: "../Design"),
				.project(target: "Todo", path: "../Todo"),
				.swiftLintPlugin
			],
			settings: .settings(base: .sources(defaultIsolation: .mainActor, internalImportsByDefault: false))
		),
		.target(
			name: "AppTests",
			destinations: .iOS,
			product: .unitTests,
			bundleId: "io.tuist.AppTests",
			deploymentTargets: .iOS("17.0"),
			infoPlist: .default,
			sources: ["Tests/**"],
			dependencies: [
				.target(name: "App"),
				.swiftLintPlugin
			],
			settings: .settings(base: .tests)
		)
	]
)
