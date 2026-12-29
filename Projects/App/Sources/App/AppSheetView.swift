import SwiftUI

struct AppSheetView: View {
	let sheet: AppSheet

	var body: some View {
		switch sheet {
		case .sheet1:
			GenericSheet(name: "sheet 1")
		}
	}
}
