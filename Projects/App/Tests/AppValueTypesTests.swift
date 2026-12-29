import Testing
@testable import App

@Suite
struct AppValueTypesTests {
	@Test("Destinations can be compared off the main actor")
	func test_AppDestination_When_ComparedOffMainActor_Should_UseValueEquality() async {
		// Given
		let destination = AppDestination.generic("Detail")

		// When
		let isEqual = await Task.detached { destination == .generic("Detail") }.value

		// Then
		#expect(isEqual)
	}

	@Test("Sheets can be hashed off the main actor")
	func test_AppSheet_When_HashedOffMainActor_Should_BeFoundInSet() async {
		// Given
		let sheets: Set<AppSheet> = [.sheet1]

		// When
		let containsSheet = await Task.detached { sheets.contains(.sheet1) }.value

		// Then
		#expect(containsSheet)
	}
}
