import SwiftUI

struct AppModalView: View {
	let modal: AppModal

	var body: some View {
		switch modal {
		case .modalFlow:
			ModalFlowScreen()
		}
	}
}
