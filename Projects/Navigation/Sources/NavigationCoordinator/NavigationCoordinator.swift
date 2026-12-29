public import Mockable

@Mockable
public protocol NavigationCoordinator: AnyObject {
	func push(_ destination: any Hashable)
	func pop()
	func popToRoot()
}
