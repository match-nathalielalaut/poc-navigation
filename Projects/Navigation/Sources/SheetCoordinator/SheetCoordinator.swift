public import Mockable

@Mockable
public protocol SheetCoordinator: AnyObject {
	associatedtype Sheet: SheetType
	var presentedSheet: Sheet? { get }
	func present(_ sheet: Sheet)
	func dismiss()
}
