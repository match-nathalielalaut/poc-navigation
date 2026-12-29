import SwiftUI
import Navigation

nonisolated enum AppTab: String, TabType {
	case home
	case favorites
	case explorer
	case library

	var id: String {
		self.rawValue
	}

	var title: String {
		self.rawValue
	}

	var icon: Image {
		switch self {
		case .home: Image(systemName: "house")
		case .favorites: Image(systemName: "star")
		case .explorer: Image(systemName: "magnifyingglass")
		case .library: Image(systemName: "book")
		}
	}
}
