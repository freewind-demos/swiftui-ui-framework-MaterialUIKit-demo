import Foundation

struct DemoFormState {
    var query = ""
    var contactName = ""
    var passcode = ""
    var wantsNotifications = true
    var requiresApproval = false
    var priority: DemoPriority = .balanced
    var layoutMode: DemoLayoutMode = .board
}

struct DemoUIState {
    var selectedPalette: DemoPalette = .ocean
    var showDialog = false
    var showSnackbar = false
    var snackbarMessage = "MaterialUIKit ready."
    var isDeploying = false
    var searchSummary = "Search idle. Pick a surface, then trigger preview."
}

enum DemoPriority: String, CaseIterable, Hashable {
    case lean = "Lean"
    case balanced = "Balanced"
    case premium = "Premium"

    var title: String { rawValue }

    var summary: String {
        switch self {
        case .lean:
            return "Fastest path, lowest polish"
        case .balanced:
            return "Default tradeoff for demos"
        case .premium:
            return "Higher motion, denser feedback"
        }
    }
}

enum DemoLayoutMode: String, CaseIterable, Hashable {
    case board = "Board"
    case checklist = "Checklist"
    case detail = "Detail"

    var title: String { rawValue }
}
