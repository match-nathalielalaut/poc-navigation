import Foundation

nonisolated enum TodoPriority: Int, Identifiable, CaseIterable {
	case low = 0
	case medium = 1
	case high = 2

	var id: Int { rawValue }

	var title: String {
		switch self {
		case .low:
			return "Low"
		case .medium:
			return "Medium"
		case .high:
			return "High"
		}
	}
}

nonisolated struct TodoItem: Identifiable {
	let id = UUID()
	var title: String
	var priority: TodoPriority

	init(title: String, priority: TodoPriority = .low) {
		self.title = title
		self.priority = priority
	}
}
