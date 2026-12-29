import SwiftUI
import Design

struct LocationPopup: View {
	@Environment(\.popupDismiss) private var dismiss

	var body: some View {
		VStack(spacing: 10) {
			Text("LocationPopup")
			Button("close") {
				dismiss()
			}
			.fontWeight(.bold)
		}
		.foregroundStyle(Color.white)
	}
}
