import SwiftUI
import Testing
@testable import Navigation

enum SampleTab: String, TabType {
	case first
	case second

	var id: String {
		self.rawValue
	}
}

@MainActor
@Suite
struct TabObservableTests {
	@Test("Pushing into a tab only changes that tab's path")
	func test_PushInTab_When_AnotherTabIsSelected_Should_AppendToTheTargetTabOnly() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		tabs.push(SampleDestination.screen1, in: .second)

		// Then
		#expect(tabs[.first].isEmpty)
		#expect(tabs[.second] == NavigationPath([SampleDestination.screen1]))
	}

	@Test("Switching tab notifies views observing the selected tab")
	func test_SwitchTo_When_SelectedTabIsObserved_Should_NotifyObservers() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		let didNotify = notifiesObservers(reading: { _ = tabs.selectedTab }, when: {
			tabs.switchTo(.second)
		})

		// Then
		#expect(didNotify)
	}

	@Test("Pushing into a tab notifies views observing that tab's path")
	func test_PushInTab_When_TabPathIsObserved_Should_NotifyObservers() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		let didNotify = notifiesObservers(reading: { _ = tabs[.second] }, when: {
			tabs.push(SampleDestination.screen1, in: .second)
		})

		// Then
		#expect(didNotify)
	}

	@Test("Popping removes the last destination of the selected tab")
	func test_Pop_When_SelectedTabHasHistory_Should_RemoveLastDestination() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)
		tabs.push(SampleDestination.screen1)
		tabs.push(SampleDestination.screen2)

		// When
		tabs.pop()

		// Then
		#expect(tabs[.first] == NavigationPath([SampleDestination.screen1]))
	}

	@Test("Popping a tab without history does not notify observers")
	func test_Pop_When_SelectedTabHasNoHistory_Should_NotNotifyObservers() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		let didNotify = notifiesObservers(reading: { _ = tabs[.first] }, when: {
			tabs.pop()
		})

		// Then
		#expect(!didNotify)
	}

	@Test("Popping to root only empties the targeted tab")
	func test_PopToRoot_When_SeveralTabsHaveHistory_Should_EmptyTheTargetTabOnly() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)
		tabs.push(SampleDestination.screen1, in: .first)
		tabs.push(SampleDestination.screen1, in: .second)

		// When
		tabs.popToRoot(for: .second)

		// Then
		#expect(tabs[.first] == NavigationPath([SampleDestination.screen1]))
		#expect(tabs[.second].isEmpty)
	}

	@Test("Popping to root a tab without history does not notify observers")
	func test_PopToRoot_When_TabHasNoHistory_Should_NotNotifyObservers() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		let didNotify = notifiesObservers(reading: { _ = tabs[.second] }, when: {
			tabs.popToRoot(for: .second)
		})

		// Then
		#expect(!didNotify)
	}

	@Test("Reading the path of a tab without history does not notify observers")
	func test_Subscript_When_TabHasNoPathYet_Should_NotNotifyObservers() {
		// Given
		let tabs = TabObservable(initialTab: SampleTab.first)

		// When
		let didNotify = notifiesObservers(reading: { _ = tabs[.first] }, when: {
			_ = tabs[.second]
		})

		// Then
		#expect(!didNotify)
	}
}
