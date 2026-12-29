public import SwiftUI

public struct PopAction {
	let action: () -> Void

	public func callAsFunction() {
		action()
	}
}

public extension EnvironmentValues {
	@Entry var pop: PopAction = PopAction(action: {
		assertionFailure("pop action undefined: apply navigationPath(for:_:) or navigationActions(for:_:)")
	})
}

extension View {
	func popAction(_ action: @escaping () -> Void) -> some View {
		self.environment(\.pop, PopAction(action: action))
	}
}
