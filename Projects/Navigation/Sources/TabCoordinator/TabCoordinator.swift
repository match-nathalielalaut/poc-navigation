public import Mockable

@Mockable
public protocol TabCoordinator: AnyObject {
	associatedtype Tab: TabType

	func switchTo(_ tab: Tab)
	func push(_ destination: any Hashable, in tab: Tab)
	func pop(for tab: Tab)
	func popToRoot(for tab: Tab)
}
