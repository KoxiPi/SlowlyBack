import SwiftUI

@main
struct SlowlyBackApp: App {
    @StateObject private var gameViewModel = GameViewModel()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(gameViewModel)
        }
    }
}
