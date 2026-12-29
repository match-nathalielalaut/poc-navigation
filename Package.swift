// swift-tools-version: 6.2
import PackageDescription

/// SPM entry point of the `Navigation` module, alongside the Tuist projects.
/// Mirrors `Tuist/ProjectDescriptionHelpers/SettingsDictionary.swift`.
let sourceSettings: [SwiftSetting] = [
	.defaultIsolation(MainActor.self),
	.enableUpcomingFeature("NonisolatedNonsendingByDefault"),
	.enableUpcomingFeature("InferIsolatedConformances"),
	.enableUpcomingFeature("ExistentialAny"),
	.enableUpcomingFeature("MemberImportVisibility"),
	.enableUpcomingFeature("InternalImportsByDefault"),
	.define("MOCKING", .when(configuration: .debug))
]

let testFiles = [
	"NavigationCoordinator/NavigationCoordinatorMockTests.swift",
	"NavigationCoordinator/NavigationObservableTests.swift",
	"SheetCoordinator/SheetObservableTests.swift",
	"TabCoordinator/TabObservableTests.swift"
]

let package = Package(
	name: "poc-navigation",
	platforms: [.iOS(.v17)],
	products: [
		.library(name: "Navigation", targets: ["Navigation"])
	],
	dependencies: [
		.package(url: "https://github.com/Kolos65/Mockable", from: "0.6.2")
	],
	targets: [
		.target(
			name: "Navigation",
			dependencies: [.product(name: "Mockable", package: "Mockable")],
			path: "Projects/Navigation/Sources",
			exclude: testFiles,
			swiftSettings: sourceSettings
		)
	]
)
