import Combine
import SwiftUI

@MainActor
final class AppShell: ObservableObject {
    let store: DemoStore

    private let handler: DemoHandler
    private var cancellables: Set<AnyCancellable> = []

    init(store: DemoStore = DemoStore()) {
        self.store = store
        self.handler = DemoHandler(store: store)

        store.objectWillChange
            .sink { [weak self] _ in
                self?.objectWillChange.send()
            }
            .store(in: &cancellables)

        handler.bootstrap()
    }

    var form: DemoFormState { store.form }
    var ui: DemoUIState { store.ui }

    var paletteOptions: [DemoPalette] { DemoPalette.allCases }
    var priorityOptions: [DemoPriority] { DemoPriority.allCases }
    var layoutOptions: [DemoLayoutMode] { DemoLayoutMode.allCases }

    var paletteBinding: Binding<DemoPalette> {
        Binding(
            get: { self.store.ui.selectedPalette },
            set: { self.handler.applyPalette($0) }
        )
    }

    var queryBinding: Binding<String> {
        Binding(
            get: { self.store.form.query },
            set: { self.store.setQuery($0) }
        )
    }

    var contactNameBinding: Binding<String> {
        Binding(
            get: { self.store.form.contactName },
            set: { self.store.setContactName($0) }
        )
    }

    var passcodeBinding: Binding<String> {
        Binding(
            get: { self.store.form.passcode },
            set: { self.store.setPasscode($0) }
        )
    }

    var wantsNotificationsBinding: Binding<Bool> {
        Binding(
            get: { self.store.form.wantsNotifications },
            set: { self.store.setWantsNotifications($0) }
        )
    }

    var requiresApprovalBinding: Binding<Bool> {
        Binding(
            get: { self.store.form.requiresApproval },
            set: { self.store.setRequiresApproval($0) }
        )
    }

    var priorityBinding: Binding<DemoPriority> {
        Binding(
            get: { self.store.form.priority },
            set: { self.store.setPriority($0) }
        )
    }

    var layoutModeBinding: Binding<DemoLayoutMode> {
        Binding(
            get: { self.store.form.layoutMode },
            set: { self.store.setLayoutMode($0) }
        )
    }

    var dialogBinding: Binding<Bool> {
        Binding(
            get: { self.store.ui.showDialog },
            set: { self.store.setDialogPresented($0) }
        )
    }

    var snackbarBinding: Binding<Bool> {
        Binding(
            get: { self.store.ui.showSnackbar },
            set: { self.store.setSnackbarPresented($0) }
        )
    }

    var launchSummary: String {
        if ui.isDeploying {
            return "Deploying \(form.layoutMode.title) surface..."
        }

        return ui.searchSummary
    }

    func performSearch() {
        handler.performSearch()
    }

    func openLaunchDialog() {
        handler.openLaunchDialog()
    }

    func confirmLaunch() {
        handler.confirmLaunch()
    }

    func cancelLaunch() {
        handler.cancelLaunch()
    }

    func runLaunchSequence() {
        handler.runLaunchSequence()
    }

    func createTicket() {
        handler.createTicket()
    }
}
