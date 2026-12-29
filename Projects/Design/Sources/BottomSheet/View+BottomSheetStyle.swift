public import SwiftUI

extension View {
	/// Styles the content of a native `sheet` as the app's bottom sheet.
	public func bottomSheetStyle() -> some View {
		self
			.padding(.horizontal, 16)
			.foregroundStyle(.white)
			.presentationDetents([.medium, .large])
			.presentationDragIndicator(.visible)
			.presentationBackground(Color.darkGrey)
			.presentationCornerRadius(16)
	}
}
