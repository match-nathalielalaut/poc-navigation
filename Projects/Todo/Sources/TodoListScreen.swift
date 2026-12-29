public import SwiftUI

public struct TodoListScreen: View {
	@State private var repository = TodoRepository()
	@State private var selectedItem: TodoItem?

	public init() {}

	public var body: some View {
		List {
			ForEach(repository.items) { item in
				Button {
					selectedItem = item
				} label: {
					VStack(alignment: .leading) {
						Text(item.title)
						Text(item.priority.title).font(.caption)
					}
				}
			}
		}
		.fullScreenCover(item: $selectedItem) { item in
			TodoEditScreen(
				item: item,
				completion: { newItem in
					repository.update(newItem)
				}
			)
		}
		.navigationTitle("Todo List")
		.navigationBarTitleDisplayMode(.inline)
	}
}
