import Navigation

nonisolated enum AppPopup: String, SheetType {
	case location

	var id: String {
		self.rawValue
	}
}
