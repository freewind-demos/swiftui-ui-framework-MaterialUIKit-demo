import SwiftUI
import MaterialUIKit

struct HomeView: View {
    @EnvironmentObject private var shell: AppShell

    var body: some View {
        NavigationContainer {
            Collection {
                SectionCard(
                    "MaterialUIKit Demo",
                    subtitle: "2 screens, 1 palette switcher, state/handler split."
                ) {
                    VStack(alignment: .leading, spacing: 10) {
                        StatusRow(label: "Palette", value: shell.ui.selectedPalette.title)
                        StatusRow(label: "Priority", value: shell.form.priority.title)
                        StatusRow(label: "Surface", value: shell.form.layoutMode.title)

                        Text(shell.launchSummary)
                            .font(.footnote)
                            .foregroundStyle(.materialUISecondaryTitle)
                    }
                }

                NavigationRoute {
                    ControlsShowcaseView()
                } label: {
                    NavigationRouteLabel(
                        systemImage: "slider.horizontal.3",
                        "Form + Search Lab"
                    )
                }

                NavigationRoute {
                    LaunchpadShowcaseView()
                } label: {
                    NavigationRouteLabel(
                        systemImage: "sparkles.rectangle.stack",
                        "Launchpad"
                    )
                }
            }
            .navigationContainerTitle("MaterialUIKit")
            .navigationContainerToolbar {
                Link(destination: URL(string: "https://github.com/aumChauhan/MaterialUIKit")!) {
                    Text("GitHub")
                        .font(.subheadline)
                        .foregroundStyle(.materialUIAccent)
                }
            }
        }
    }
}

private struct StatusRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.materialUISecondaryTitle)

            Spacer()

            Text(value)
                .fontWeight(.semibold)
                .foregroundStyle(.materialUIPrimaryTitle)
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppShell())
}
