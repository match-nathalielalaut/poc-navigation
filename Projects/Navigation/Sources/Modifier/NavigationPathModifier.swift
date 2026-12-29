public import SwiftUI

extension View {
	public func navigationPath<D: DestinationType>(for type: D.Type, _ path: Binding<NavigationPath>) -> some View {
		self.modifier(NavigationPathModifier<D>(path: path))
	}
}

struct NavigationPathModifier<T>: ViewModifier where T: DestinationType {
	@Binding var path: NavigationPath

	func body(content: Content) -> some View {
		content
			.pushAction(for: T.self) { dest in
				path.append(dest)
			}
			.popAction {
				guard !path.isEmpty else { return }
				path.removeLast()
			}
			.popToRootAction {
				guard !path.isEmpty else { return }
				path.removeLast(path.count)
			}
	}
}
