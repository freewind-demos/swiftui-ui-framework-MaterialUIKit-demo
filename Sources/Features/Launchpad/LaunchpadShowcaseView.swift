import SwiftUI
import MaterialUIKit

struct LaunchpadShowcaseView: View {
    @EnvironmentObject private var shell: AppShell

    var body: some View {
        NavigationContainer {
            Collection(style: .plain) {
                SectionCard(
                    "Action Buttons",
                    subtitle: "Mix primary CTA, secondary CTA, dialog trigger."
                ) {
                    ActionButton("Primary launch", style: .filledStretched) {
                        shell.runLaunchSequence()
                    }

                    ActionButton("Review before ship", style: .outlineStretched) {
                        shell.openLaunchDialog()
                    }

                    ActionButton("Low-key action", style: .text) {
                        shell.performSearch()
                    }
                }

                SectionCard(
                    "Live Status",
                    subtitle: "ProgressBar turns on only during async launch simulation."
                ) {
                    HStack(spacing: 14) {
                        if shell.ui.isDeploying {
                            ProgressBar(lineWidth: 3)
                        } else {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.materialUIAccent)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(shell.ui.isDeploying ? "Building launch pack" : "Ready")
                                .fontWeight(.semibold)

                            Text(shell.launchSummary)
                                .font(.footnote)
                                .foregroundStyle(.materialUISecondaryTitle)
                        }
                    }
                }

                SectionCard(
                    "State Snapshot",
                    subtitle: "Current store shape, exposed as lightweight review data."
                ) {
                    SnapshotRow(label: "Contact", value: shell.form.contactName.isEmpty ? "team" : shell.form.contactName)
                    SnapshotRow(label: "Priority", value: shell.form.priority.title)
                    SnapshotRow(label: "Updates", value: shell.form.wantsNotifications ? "On" : "Off")
                    SnapshotRow(label: "Approval", value: shell.form.requiresApproval ? "Required" : "Skip")
                }
            }
            .navigationContainerTopBar(
                title: "Launchpad",
                backButtonHidden: false,
                style: .inline
            )
        }
        .dialog(
            isPresented: shell.dialogBinding,
            titleKey: "Ship prototype?",
            message: "Push \(shell.form.layoutMode.title) surface with \(shell.form.priority.title) polish.",
            primaryActionKey: "Ship",
            primaryAction: {
                shell.confirmLaunch()
            },
            secondaryActionKey: "Back",
            secondaryAction: {
                shell.cancelLaunch()
            }
        )
        .snackbar(
            isPresented: shell.snackbarBinding,
            message: shell.ui.snackbarMessage
        )
        .floatingActionButton(systemImage: "plus", titleKey: "Ticket") {
            shell.createTicket()
        }
    }
}

private struct SnapshotRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.materialUISecondaryTitle)

            Spacer()

            Text(value)
                .fontWeight(.medium)
                .foregroundStyle(.materialUIPrimaryTitle)
        }
    }
}

#Preview {
    LaunchpadShowcaseView()
        .environmentObject(AppShell())
}
