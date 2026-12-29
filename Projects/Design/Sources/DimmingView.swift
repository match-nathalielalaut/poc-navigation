import SwiftUI

struct DimmingView: View {
	let isVisible: Bool

	var body: some View {
		if isVisible {
			Color.black
				.opacity(0.4)
				.ignoresSafeArea()
				.transition(.opacity)
		}
	}
}
