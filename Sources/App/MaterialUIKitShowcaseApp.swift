import SwiftUI

@main
struct MaterialUIKitShowcaseApp: App {
    @StateObject private var shell = AppShell()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(shell)
        }
    }
}
