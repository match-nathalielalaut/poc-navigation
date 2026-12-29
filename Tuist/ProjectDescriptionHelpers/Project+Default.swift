import ProjectDescription

extension Project.Options {
	public static func `default`() -> Self {
		.options(
			automaticSchemesOptions: .enabled(
				codeCoverageEnabled: true,
				testingOptions: [
					.randomExecutionOrdering
				]
			),
			textSettings: .textSettings(
				usesTabs: true,
				indentWidth: 4,
				tabWidth: 4
			)
		)
	}
}
