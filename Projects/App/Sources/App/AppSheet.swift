import Navigation

nonisolated enum AppSheet: String, SheetType {
	case sheet1

	var id: String {
		self.rawValue
	}
}
