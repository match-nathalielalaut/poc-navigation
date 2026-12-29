import SwiftUI
import Navigation

struct GenericScreen: View {
	@Environment(MainCoordinator.self) private var mainCoordinator
	@Environment(PushAction<AppDestination>.self) private var push
	@Environment(\.pop) private var pop
	@Environment(\.popToRoot) private var popToRoot

	let name: String

	var body: some View {
		List {
			Text("Generic screen: \(name)")
			NavigationLink(value: AppDestination.generic("foo")) {
				Text("with a navigation link")
			}
			Button("push") {
				push(.generic("Screen 1 from \(name)"))
			}
			Button("pop") {
				pop()
			}
			Button("pop to root") {
				popToRoot()
			}
			Button("push todo list") {
				push(.list)
			}
			// The tab bar's presentations are hidden behind an ongoing presentation.
			if mainCoordinator.isPresenting {
				Button("dismiss self") {
					mainCoordinator.dismiss()
				}
			} else {
				Button("push explorer + switch tab") {
					mainCoordinator.switchTo(.explorer)
					mainCoordinator.push(.generic("Screen 1 from \(name)"), in: .explorer)
				}
				Button("present modal flow") {
					mainCoordinator.present(.modalFlow)
				}
				Button("present bottom sheet") {
					mainCoordinator.present(.sheet1)
				}
				Button("present location") {
					mainCoordinator.present(.location)
				}
			}
		}
		.navigationTitle(name)
	}
}
