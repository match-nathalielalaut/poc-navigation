import SwiftUI

struct TodoEditScreen: View {
	@State private var item: TodoItem
	@Environment(\.dismiss) private var dismiss

	private let completion: (TodoItem) -> Void

	init(item: TodoItem, completion: @escaping (TodoItem) -> Void) {
		_item = State(initialValue: item)
		self.completion = completion
	}

	var body: some View {
		NavigationStack {
			List {
				TextField("Title", text: $item.title)
				NavigationLink(value: item.priority) {
					HStack {
						Text("Priority")
						Spacer()
						Text(item.priority.title)
					}
				}
			}
			.navigationTitle("Edit")
			.navigationBarTitleDisplayMode(.inline)
			.toolbar {
				ToolbarItem(placement: .topBarLeading) {
					Button("Close") {
						dismiss()
					}
				}

				ToolbarItem(placement: .topBarTrailing) {
					Button("Save") {
						completion(item)
						dismiss()
					}
				}
			}
			.navigationDestination(for: TodoPriority.self) { _ in
				TodoPriorityScreen(selectedValue: $item.priority)
			}
		}
	}
}
