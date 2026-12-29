import SwiftUI
import Design
import Navigation

struct ModalFlowScreen: View {
	@Environment(MainCoordinator.self) private var mainCoordinator
	@State private var navigation = NavigationObservable()
	@State private var sheet = SheetObservable<AppSheet>()

	private let name = "modal flow"

	var body: some View {
		NavigationStack(path: $navigation.path) {
			List {
				Text("Hello generic screen: \(name)")
				Button("push") {
					navigation.push(AppDestination.generic("Screen 1 from \(name)"))
				}
				Button("pop") {
					navigation.pop()
				}
				Button("pop to root") {
					navigation.popToRoot()
				}
				Button("dismiss and push in current tab") {
					mainCoordinator.dismissAndPush(.generic("Screen 1 from \(name)"))
				}
				Button("dismiss") {
					mainCoordinator.dismiss()
				}
				Button("present bottom sheet") {
					sheet.present(.sheet1)
				}
			}
			.navigationDestination(for: AppDestination.self) { destination in
				AppDestinationView(destination: destination)
					.navigationActions(for: AppDestination.self, navigation)
			}
		}
		.sheet(item: $sheet.presentedSheet) { item in
			AppSheetView(sheet: item)
				.pushAction(for: AppDestination.self) { destination in
					sheet.dismiss()
					navigation.push(destination)
				}
				.bottomSheetStyle()
		}
	}
}
