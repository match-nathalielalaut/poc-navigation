import SwiftUI

struct PopupContainerView<Content: View>: View {
	@ViewBuilder var content: () -> Content

	var body: some View {
		content()
			.frame(maxWidth: 320)
			.padding(.vertical, 32)
			.padding(.horizontal, 16)
			.background(Color.darkGrey, in: .rect(cornerRadius: 8))
			.padding(.horizontal, 32)
			.accessibilityAddTraits(.isModal)
	}
}
