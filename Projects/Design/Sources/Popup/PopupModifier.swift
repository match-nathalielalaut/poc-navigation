import SwiftUI

struct PopupModifier<Item, PopupContent>: ViewModifier where Item: Identifiable, PopupContent: View {
	@Binding var item: Item?
	@ViewBuilder var popupContent: (Item) -> PopupContent

	func body(content: Content) -> some View {
		content
			.overlay {
				DimmingView(isVisible: item != nil)
			}
			.overlay {
				if let value = item {
					PopupContainerView {
						popupContent(value)
					}
					.transition(.asymmetric(
						insertion: .opacity.combined(with: .scale(scale: 1.1)),
						removal: .opacity
					))
					.popupDismissAction {
						item = nil
					}
				}
			}
			.animation(.snappy(duration: 0.3), value: item?.id)
	}
}
