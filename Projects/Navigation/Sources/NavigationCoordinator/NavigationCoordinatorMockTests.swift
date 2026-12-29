import Mockable
import Testing
@testable import Navigation

@MainActor
@Suite
struct NavigationCoordinatorMockTests {
	@Test("The generated mock records push calls")
	func test_NavigationCoordinator_When_PushIsCalled_Should_RecordTheCall() {
		// Given
		let coordinator = MockNavigationCoordinator()
		given(coordinator)
			.push(.any)
			.willReturn()

		// When
		coordinator.push(SampleDestination.screen1)

		// Then
		verify(coordinator)
			.push(.any)
			.called(.once)
	}
}
