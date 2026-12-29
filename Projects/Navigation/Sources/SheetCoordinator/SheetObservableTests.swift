import Testing
@testable import Navigation

@MainActor
@Suite
struct SheetObservableTests {
	@Test("Presenting a sheet exposes it as the presented sheet")
	func test_Present_When_NoSheetIsPresented_Should_ExposeThePresentedSheet() {
		// Given
		let sheets = SheetObservable<SampleSheet>()

		// When
		sheets.present(.sheet1)

		// Then
		#expect(sheets.presentedSheet == .sheet1)
	}

	@Test("Dismissing clears the presented sheet")
	func test_Dismiss_When_SheetIsPresented_Should_ClearThePresentedSheet() {
		// Given
		let sheets = SheetObservable<SampleSheet>()
		sheets.present(.sheet1)

		// When
		sheets.dismiss()

		// Then
		#expect(sheets.presentedSheet == nil)
	}

	@Test("Presenting notifies views observing the presented sheet")
	func test_Present_When_PresentedSheetIsObserved_Should_NotifyObservers() {
		// Given
		let sheets = SheetObservable<SampleSheet>()

		// When
		let didNotify = notifiesObservers(reading: { _ = sheets.presentedSheet }, when: {
			sheets.present(.sheet2)
		})

		// Then
		#expect(didNotify)
	}
}
