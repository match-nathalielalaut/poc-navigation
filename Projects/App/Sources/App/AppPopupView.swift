import SwiftUI

struct AppPopupView: View {
	let popup: AppPopup

	var body: some View {
		switch popup {
		case .location:
			LocationPopup()
		}
	}
}
