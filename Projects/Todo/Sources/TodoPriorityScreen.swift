import SwiftUI

struct TodoPriorityScreen: View {
	@Binding var selectedValue: TodoPriority
	@Environment(\.dismiss) private var dismiss

	var body: some View {
		List {
			ForEach(TodoPriority.allCases) { priority in
				Button {
					selectedValue = priority
					dismiss()
				} label: {
					Text(priority.title)
				}
			}
		}
		.navigationTitle("Priority")
		.navigationBarTitleDisplayMode(.inline)
	}
}
