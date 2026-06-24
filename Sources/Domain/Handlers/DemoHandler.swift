import Foundation
import MaterialUIKit

@MainActor
final class DemoHandler {
    private let store: DemoStore

    init(store: DemoStore) {
        self.store = store
    }

    func bootstrap() {
        applyPalette(store.ui.selectedPalette)
    }

    func applyPalette(_ palette: DemoPalette) {
        store.setPalette(palette)
        MaterialUIKit.configuration = palette.configuration
    }

    func performSearch() {
        let query = store.form.query.trimmingCharacters(in: .whitespacesAndNewlines)

        let summary: String
        if query.isEmpty {
            summary = "Search idle. Enter a component, pattern, or screen intent."
        } else {
            summary = "Matched \(store.form.layoutMode.title) surface for \"\(query)\"."
        }

        store.setSearchSummary(summary)
        store.setSnackbar(message: summary, isPresented: true)
    }

    func openLaunchDialog() {
        store.setDialogPresented(true)
    }

    func confirmLaunch() {
        store.setDialogPresented(false)

        let name = normalizedName
        store.setSnackbar(message: "Prototype shipped for \(name).", isPresented: true)
    }

    func cancelLaunch() {
        store.setDialogPresented(false)
        store.setSnackbar(message: "Review paused.", isPresented: true)
    }

    func runLaunchSequence() {
        guard !store.ui.isDeploying else { return }

        store.setDeploying(true)
        store.setSnackbarPresented(false)

        Task {
            try? await Task.sleep(for: .milliseconds(1200))
            await finishLaunch()
        }
    }

    func createTicket() {
        store.setSnackbar(message: "FAB queued a follow-up ticket.", isPresented: true)
    }

    private func finishLaunch() {
        store.setDeploying(false)
        store.setSnackbar(message: "Launch pack ready for \(normalizedName).", isPresented: true)
    }

    private var normalizedName: String {
        let value = store.form.contactName.trimmingCharacters(in: .whitespacesAndNewlines)
        return value.isEmpty ? "team" : value
    }
}
