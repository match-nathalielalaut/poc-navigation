public import Observation

@Observable
public final class SheetObservable<Sheet: SheetType>: SheetCoordinator {
	public var presentedSheet: Sheet?

	public init() {}

	/// Swift 6.3 `-O` crashes on the deinit of a MainActor-isolated generic class.
	nonisolated deinit {}

	public func present(_ sheet: Sheet) {
		presentedSheet = sheet
	}

	public func dismiss() {
		presentedSheet = nil
	}
}
