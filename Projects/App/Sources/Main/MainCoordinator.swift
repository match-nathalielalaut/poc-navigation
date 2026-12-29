import Navigation
import Observation
import SwiftUI

@Observable
final class MainCoordinator {
	var presentedSheet: AppSheet?
	var presentedModal: AppModal?
	var presentedPopup: AppPopup?

	var selectedTab: AppTab {
		get { tabObservable.selectedTab }
		set { tabObservable.selectedTab = newValue }
	}

	subscript(tab: AppTab) -> NavigationPath {
		get { tabObservable[tab] }
		set { tabObservable[tab] = newValue }
	}

	private let tabObservable: TabObservable<AppTab>

	init(initialTab: AppTab) {
		tabObservable = TabObservable<AppTab>(initialTab: initialTab)
	}

	func switchTo(_ tab: AppTab) {
		tabObservable.switchTo(tab)
	}

	func push(_ destination: AppDestination) {
		tabObservable.push(destination)
	}

	func push(_ destination: AppDestination, in tab: AppTab) {
		tabObservable.push(destination, in: tab)
	}

	func present(_ sheet: AppSheet) {
		presentedSheet = sheet
	}

	func present(_ modal: AppModal) {
		presentedModal = modal
	}

	func present(_ popup: AppPopup) {
		presentedPopup = popup
	}

	var isPresenting: Bool {
		presentedSheet != nil || presentedModal != nil || presentedPopup != nil
	}

	func dismissAndPush(_ destination: AppDestination) {
		dismiss()
		push(destination)
	}

	func dismiss() {
		presentedSheet = nil
		presentedModal = nil
		presentedPopup = nil
	}
}
