import Navigation

nonisolated enum AppModal: String, SheetType {
	case modalFlow

	var id: String {
		self.rawValue
	}
}
