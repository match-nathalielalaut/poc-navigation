public import Observation
public import SwiftUI

@Observable
public final class NavigationObservable: NavigationCoordinator {
	public var path: NavigationPath

	public init() {
		self.path = NavigationPath()
	}

	public func push(_ destination: any Hashable) {
		path.append(destination)
	}

	public func pop() {
		guard !path.isEmpty else {
			return
		}
		path.removeLast()
	}

	public func popToRoot() {
		guard !path.isEmpty else {
			return
		}
		path.removeLast(path.count)
	}
}
