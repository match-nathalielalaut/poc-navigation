public import SwiftUI

public struct PopupDismissAction {
	let action: () -> Void

	public func callAsFunction() {
		action()
	}
}

public extension EnvironmentValues {
	@Entry var popupDismiss = PopupDismissAction(action: {
		assertionFailure("popupDismiss action undefined: read it inside popup(item:content:)")
	})
}

extension View {
	func popupDismissAction(_ action: @escaping () -> Void) -> some View {
		self.environment(\.popupDismiss, .init(action: action))
	}
}
