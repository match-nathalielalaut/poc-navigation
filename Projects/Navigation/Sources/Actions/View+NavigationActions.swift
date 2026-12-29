public import SwiftUI

extension View {
	public func navigationActions<D>(
		for type: D.Type,
		_ coordinator: some NavigationCoordinator
	) -> some View where D: DestinationType {
		self
			.pushAction(for: type) { coordinator.push($0) }
			.popAction { coordinator.pop() }
			.popToRootAction { coordinator.popToRoot() }
	}
}
