import SwiftUI
import MaterialUIKit

struct ControlsShowcaseView: View {
    @EnvironmentObject private var shell: AppShell

    var body: some View {
        NavigationContainer {
            Collection(style: .plain) {
                SectionCard(
                    "Theme",
                    subtitle: "Swap palette + surface mode. MaterialUIKit config updates globally."
                ) {
                    SegmentedButton(
                        shell.paletteOptions,
                        id: \.self,
                        selection: shell.paletteBinding
                    ) { palette in
                        Text(palette.title)
                    }

                    SegmentedButton(
                        shell.layoutOptions,
                        id: \.self,
                        selection: shell.layoutModeBinding
                    ) { layout in
                        Text(layout.title)
                    }

                    Text(shell.ui.selectedPalette.subtitle)
                        .font(.footnote)
                        .foregroundStyle(.materialUISecondaryTitle)
                }

                SectionCard(
                    "Search + Inputs",
                    subtitle: "Public API only: SearchBox, TextBox, SecureTextBox."
                ) {
                    SearchBox("Search components", searchText: shell.queryBinding) {
                        shell.performSearch()
                    }

                    Text(shell.ui.searchSummary)
                        .font(.footnote)
                        .foregroundStyle(.materialUISecondaryTitle)

                    TextBox(systemImage: "person", "Contact name", text: shell.contactNameBinding)

                    SecureTextBox(
                        systemImage: "lock",
                        "Review passcode",
                        text: shell.passcodeBinding
                    )
                }

                SectionCard(
                    "Toggles",
                    subtitle: "Checkbox + Switch wrapped with explicit labels."
                ) {
                    LabeledCheckboxRow(
                        title: "Email design updates",
                        isOn: shell.wantsNotificationsBinding
                    )

                    LabeledSwitchRow(
                        title: "Requires approval flow",
                        isOn: shell.requiresApprovalBinding
                    )
                }

                SectionCard(
                    "Priority",
                    subtitle: "RadioButtonGroup drives downstream launch tone."
                ) {
                    RadioButtonGroup(
                        shell.priorityOptions,
                        id: \.self,
                        selection: shell.priorityBinding
                    ) { priority in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(priority.title)

                            Text(priority.summary)
                                .font(.caption)
                                .foregroundStyle(.materialUISecondaryTitle)
                        }
                    }
                }
            }
            .navigationContainerTopBar(
                title: "Form + Search",
                backButtonHidden: false,
                style: .inline
            )
        }
    }
}

private struct LabeledCheckboxRow: View {
    let title: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .foregroundStyle(.materialUIPrimaryTitle)

            Spacer()

            Checkbox("", isOn: $isOn)
        }
    }
}

private struct LabeledSwitchRow: View {
    let title: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .foregroundStyle(.materialUIPrimaryTitle)

            Spacer()

            Switch("", isOn: $isOn)
        }
    }
}

#Preview {
    ControlsShowcaseView()
        .environmentObject(AppShell())
}
