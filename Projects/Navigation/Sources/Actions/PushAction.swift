public import Observation
public import SwiftUI

/// Holds no mutable state: conforming to `Observable` only makes it injectable with `environment(_:)`.
public final class PushAction<T: DestinationType>: Observable {
	let action: (T) -> Void

	init(action: @escaping (T) -> Void) {
		self.action = action
	}

	/// Swift 6.3 `-O` crashes on the deinit of a MainActor-isolated generic class.
	nonisolated deinit {}

	public func callAsFunction(_ destination: T) {
		action(destination)
	}
}

extension View {
	public func pushAction<D>(for type: D.Type, _ action: @escaping (D) -> Void) -> some View where D: DestinationType {
		self.environment(PushAction(action: action))
	}
}
