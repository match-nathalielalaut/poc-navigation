import Observation
import os
import SwiftUI
import Testing
@testable import Navigation

enum SampleDestination: DestinationType {
	case screen1
	case screen2
}

enum SampleSheet: String, SheetType {
	case sheet1
	case sheet2

	var id: String {
		self.rawValue
	}
}

/// The `onChange` closure of `withObservationTracking` is `@Sendable`, hence the lock.
@MainActor
func notifiesObservers(reading read: () -> Void, when mutate: () -> Void) -> Bool {
	let didChange = OSAllocatedUnfairLock(initialState: false)
	withObservationTracking(read, onChange: { didChange.withLock { $0 = true } })
	mutate()
	return didChange.withLock { $0 }
}

@MainActor
@Suite
struct NavigationObservableTests {
	@Test("Pushing destinations appends them in order")
	func test_Push_When_TwoDestinationsArePushed_Should_AppendThemInOrder() {
		// Given
		let navigation = NavigationObservable()

		// When
		navigation.push(SampleDestination.screen1)
		navigation.push(SampleDestination.screen2)

		// Then
		#expect(navigation.path == NavigationPath([SampleDestination.screen1, SampleDestination.screen2]))
	}

	@Test("Popping removes only the last destination")
	func test_Pop_When_PathHasTwoDestinations_Should_RemoveTheLastOne() {
		// Given
		let navigation = NavigationObservable()
		navigation.push(SampleDestination.screen1)
		navigation.push(SampleDestination.screen2)

		// When
		navigation.pop()

		// Then
		#expect(navigation.path == NavigationPath([SampleDestination.screen1]))
	}

	@Test("Popping an empty path does not notify observers")
	func test_Pop_When_PathIsEmpty_Should_NotNotifyObservers() {
		// Given
		let navigation = NavigationObservable()

		// When
		let didNotify = notifiesObservers(reading: { _ = navigation.path }, when: {
			navigation.pop()
		})

		// Then
		#expect(!didNotify)
	}

	@Test("Popping to root removes every destination")
	func test_PopToRoot_When_PathHasDestinations_Should_EmptyThePath() {
		// Given
		let navigation = NavigationObservable()
		navigation.push(SampleDestination.screen1)
		navigation.push(SampleDestination.screen2)

		// When
		navigation.popToRoot()

		// Then
		#expect(navigation.path.isEmpty)
	}

	@Test("Pushing notifies views observing the path")
	func test_Push_When_PathIsObserved_Should_NotifyObservers() {
		// Given
		let navigation = NavigationObservable()

		// When
		let didNotify = notifiesObservers(reading: { _ = navigation.path }, when: {
			navigation.push(SampleDestination.screen1)
		})

		// Then
		#expect(didNotify)
	}

	@Test("Popping to root an empty path does not notify observers")
	func test_PopToRoot_When_PathIsEmpty_Should_NotNotifyObservers() {
		// Given
		let navigation = NavigationObservable()

		// When
		let didNotify = notifiesObservers(reading: { _ = navigation.path }, when: {
			navigation.popToRoot()
		})

		// Then
		#expect(!didNotify)
	}
}
