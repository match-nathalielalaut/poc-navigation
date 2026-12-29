public import SwiftUI

public struct PopToRootAction {
	let action: () -> Void

	public func callAsFunction() {
		action()
	}
}

public extension EnvironmentValues {
	@Entry var popToRoot: PopToRootAction = PopToRootAction(action: {
		assertionFailure("popToRoot action undefined: apply navigationPath(for:_:) or navigationActions(for:_:)")
	})
}

extension View {
	func popToRootAction(_ action: @escaping () -> Void) -> some View {
		self.environment(\.popToRoot, PopToRootAction(action: action))
	}
}
