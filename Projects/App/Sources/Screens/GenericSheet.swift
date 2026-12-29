import Navigation
import SwiftUI

struct GenericSheet: View {
	@Environment(PushAction<AppDestination>.self) private var push
	@Environment(\.dismiss) private var dismiss
	@Environment(\.appColor) private var appColor

	let name: String

	var body: some View {
		VStack(alignment: .leading, spacing: 8) {
			Text("Hello, bottom sheet \(name)!")
				.foregroundStyle(appColor)
			Text(
				"""
				Lorem ipsum dolor sit amet, consectetur adipiscing elit.
				Nullam auctor quam id massa faucibus dignissim
				Nullam eget metus id nisl malesuada condimentum.
				Nam viverra fringilla erat, ut fermentum nunc feugiat eu.
				"""
			)
			Button("Push behind") {
				push(.generic("from bottom in \(name)"))
			}
			Button("Dismiss") {
				dismiss()
			}
		}
		.frame(maxWidth: .infinity, alignment: .leading)
	}
}
