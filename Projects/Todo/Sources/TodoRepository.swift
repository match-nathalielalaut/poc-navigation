import Observation

@Observable
final class TodoRepository {
	var items: [TodoItem] = []

	init() {
		items = [
			TodoItem(title: "Read a book"),
			TodoItem(title: "Go for a walk"),
			TodoItem(title: "Learn SwiftUI"),
			TodoItem(title: "Build a todo app")
		]
	}

	func update(_ item: TodoItem) {
		guard let index = items.firstIndex(where: { $0.id == item.id }) else {
			return
		}
		items[index] = item
	}
}
