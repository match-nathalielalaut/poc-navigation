import SwiftUI
import Todo

struct AppDestinationView: View {
	let destination: AppDestination

	var body: some View {
		switch destination {
		case .generic(let name):
			GenericScreen(name: name)
		case .list:
			TodoListScreen()
		}
	}
}
