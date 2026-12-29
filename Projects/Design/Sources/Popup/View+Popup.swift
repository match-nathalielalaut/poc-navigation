public import SwiftUI

extension View {
	public func popup<Item, Content>(
		item: Binding<Item?>,
		@ViewBuilder content: @escaping (Item) -> Content
	) -> some View where Item: Identifiable, Content: View {
		self.modifier(PopupModifier(item: item, popupContent: content))
	}
}
