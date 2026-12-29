import Observation
import os
import SwiftUI
import Testing
@testable import App

@MainActor
@Suite
struct MainCoordinatorTests {
	@Test("Switching tab notifies views observing the selected tab")
	func test_SwitchTo_When_SelectedTabIsObserved_Should_NotifyObservers() {
		// Given
		let coordinator = MainCoordinator(initialTab: .home)

		// When
		let didNotify = notifiesObservers(reading: { _ = coordinator.selectedTab }, when: {
			coordinator.switchTo(.explorer)
		})

		// Then
		#expect(didNotify)
		#expect(coordinator.selectedTab == .explorer)
	}

	@Test("Presenting a sheet notifies views observing it")
	func test_PresentSheet_When_PresentedSheetIsObserved_Should_NotifyObservers() {
		// Given
		let coordinator = MainCoordinator(initialTab: .home)

		// When
		let didNotify = notifiesObservers(reading: { _ = coordinator.presentedSheet }, when: {
			coordinator.present(AppSheet.sheet1)
		})

		// Then
		#expect(didNotify)
	}

	@Test("Nothing is presented right after launch")
	func test_IsPresenting_When_NothingWasPresented_Should_BeFalse() {
		// Given
		let coordinator = MainCoordinator(initialTab: .home)

		// When
		let isPresenting = coordinator.isPresenting

		// Then
		#expect(!isPresenting)
	}

	@Test("Presenting a modal makes the coordinator report a presentation")
	func test_IsPresenting_When_ModalIsPresented_Should_BeTrue() {
		// Given
		let coordinator = MainCoordinator(initialTab: .home)

		// When
		coordinator.present(AppModal.modalFlow)

		// Then
		#expect(coordinator.isPresenting)
	}

	@Test("Dismissing and pushing closes the sheet and pushes into the selected tab")
	func test_DismissAndPush_When_SheetIsPresented_Should_DismissAndAppendToSelectedTab() {
		// Given
		let coordinator = MainCoordinator(initialTab: .home)
		coordinator.present(AppSheet.sheet1)

		// When
		coordinator.dismissAndPush(.generic("Detail"))

		// Then
		#expect(coordinator.presentedSheet == nil)
		#expect(coordinator[.home] == NavigationPath([AppDestination.generic("Detail")]))
	}

	/// The `onChange` closure of `withObservationTracking` is `@Sendable`, hence the lock.
	private func notifiesObservers(reading read: () -> Void, when mutate: () -> Void) -> Bool {
		let didChange = OSAllocatedUnfairLock(initialState: false)
		withObservationTracking(read, onChange: { didChange.withLock { $0 = true } })
		mutate()
		return didChange.withLock { $0 }
	}
}
