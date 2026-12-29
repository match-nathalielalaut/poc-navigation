import ProjectDescription

extension SettingsDictionary {
	public static func sources(
		defaultIsolation: DefaultActorIsolation,
		internalImportsByDefault: Bool
	) -> SettingsDictionary {
		SettingsDictionary()
			.swiftConcurrency(defaultIsolation: defaultIsolation)
			.upcomingFeatures(internalImportsByDefault: internalImportsByDefault)
	}

	/// Suites that need the main actor declare `@MainActor` explicitly.
	public static let tests = SettingsDictionary()
		.swiftConcurrency(defaultIsolation: .nonisolated)
		.upcomingFeatures(internalImportsByDefault: false)

	/// Swift 6 language mode + Approachable Concurrency (SE-0461 `nonisolated(nonsending)` and
	/// SE-0470 isolated conformances), with an explicit default actor isolation (SE-0466).
	public func swiftConcurrency(defaultIsolation: DefaultActorIsolation) -> SettingsDictionary {
		merging([
			"SWIFT_VERSION": "6",
			"SWIFT_APPROACHABLE_CONCURRENCY": "YES",
			"SWIFT_DEFAULT_ACTOR_ISOLATION": SettingValue(stringLiteral: defaultIsolation.rawValue)
		])
	}

	/// Opt-in language features not yet enabled by Swift 6 nor by Approachable Concurrency.
	public func upcomingFeatures(internalImportsByDefault: Bool) -> SettingsDictionary {
		merging([
			"SWIFT_UPCOMING_FEATURE_EXISTENTIAL_ANY": "YES",
			"SWIFT_UPCOMING_FEATURE_MEMBER_IMPORT_VISIBILITY": "YES",
			"SWIFT_UPCOMING_FEATURE_INTERNAL_IMPORTS_BY_DEFAULT": SettingValue(booleanLiteral: internalImportsByDefault)
		])
	}
}

public enum DefaultActorIsolation: String {
	case mainActor = "MainActor"
	case nonisolated
}

extension Settings {
	/// `MOCKING` is Debug-only so that Mockable generates no mock code in Release builds.
	public static func applying(_ base: SettingsDictionary, enableMocking: Bool = false) -> Settings {
		guard enableMocking else {
			return .settings(base: base)
		}
		return .settings(
			base: base,
			debug: ["SWIFT_ACTIVE_COMPILATION_CONDITIONS": "$(inherited) DEBUG MOCKING"],
			defaultSettings: .recommended(excluding: ["SWIFT_ACTIVE_COMPILATION_CONDITIONS"])
		)
	}
}
