import SwiftUI
import Design
import Navigation

struct MainScreen: View {
	@State private var coordinator = MainCoordinator(initialTab: .home)

	var body: some View {
		TabView(selection: $coordinator.selectedTab) {
			ForEach(AppTab.allCases) { tab in
				NavigationStack(path: $coordinator[tab]) {
					GenericScreen(name: tab.title)
						.navigationDestination(for: AppDestination.self) { destination in
							AppDestinationView(destination: destination)
						}
				}
				.tabItem {
					Text(tab.title)
					tab.icon
				}
				.tag(tab)
				.navigationPath(for: AppDestination.self, $coordinator[tab])
			}
		}
		.fullScreenCover(item: $coordinator.presentedModal) { item in
			AppModalView(modal: item)
		}
		.popup(item: $coordinator.presentedPopup) { item in
			AppPopupView(popup: item)
		}
		.sheet(item: $coordinator.presentedSheet) { item in
			AppSheetView(sheet: item)
				.pushAction(for: AppDestination.self, coordinator.dismissAndPush)
				.bottomSheetStyle()
		}
		.environment(\.appColor, .blue)
		.environment(coordinator)
	}
}
