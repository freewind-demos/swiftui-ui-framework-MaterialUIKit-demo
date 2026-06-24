import Foundation

@MainActor
final class DemoStore: ObservableObject {
    @Published private(set) var form = DemoFormState()
    @Published private(set) var ui = DemoUIState()

    func setPalette(_ palette: DemoPalette) {
        ui.selectedPalette = palette
    }

    func setQuery(_ value: String) {
        form.query = value
    }

    func setContactName(_ value: String) {
        form.contactName = value
    }

    func setPasscode(_ value: String) {
        form.passcode = value
    }

    func setWantsNotifications(_ value: Bool) {
        form.wantsNotifications = value
    }

    func setRequiresApproval(_ value: Bool) {
        form.requiresApproval = value
    }

    func setPriority(_ value: DemoPriority) {
        form.priority = value
    }

    func setLayoutMode(_ value: DemoLayoutMode) {
        form.layoutMode = value
    }

    func setDialogPresented(_ value: Bool) {
        ui.showDialog = value
    }

    func setSnackbar(message: String, isPresented: Bool) {
        ui.snackbarMessage = message
        ui.showSnackbar = isPresented
    }

    func setSnackbarPresented(_ value: Bool) {
        ui.showSnackbar = value
    }

    func setDeploying(_ value: Bool) {
        ui.isDeploying = value
    }

    func setSearchSummary(_ value: String) {
        ui.searchSummary = value
    }
}
