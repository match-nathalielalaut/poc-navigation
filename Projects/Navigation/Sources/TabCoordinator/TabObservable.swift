public import Observation
public import SwiftUI

@Observable
public final class TabObservable<Tab: TabType>: NavigationCoordinator, TabCoordinator {
	public var selectedTab: Tab
	private var paths: [Tab: NavigationPath] = [:]

	public subscript(tab: Tab) -> NavigationPath {
		get { paths[tab] ?? NavigationPath() }
		set { paths[tab] = newValue }
	}

	public init(initialTab: Tab) {
		self.selectedTab = initialTab
	}

	/// Swift 6.3 `-O` crashes on the deinit of a MainActor-isolated generic class.
	nonisolated deinit {}

	public func switchTo(_ tab: Tab) {
		selectedTab = tab
	}

	public func push(_ destination: any Hashable) {
		push(destination, in: selectedTab)
	}

	public func push(_ destination: any Hashable, in tab: Tab) {
		paths[tab, default: NavigationPath()].append(destination)
	}

	public func pop() {
		pop(for: selectedTab)
	}

	public func pop(for tab: Tab) {
		guard paths[tab]?.isEmpty == false else { return }
		paths[tab]?.removeLast()
	}

	public func popToRoot() {
		popToRoot(for: selectedTab)
	}

	public func popToRoot(for tab: Tab) {
		guard paths[tab]?.isEmpty == false else { return }
		paths[tab] = NavigationPath()
	}
}
