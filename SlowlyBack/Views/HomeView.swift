import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var viewModel: GameViewModel

    var body: some View {
        TabView {
            NavigationStack {
                ScreenBackground {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 18) {
                            header
                            WorldView(progress: viewModel.restoration)
                            restorationCard
                            messageCard
                        }
                        .padding(20)
                        .padding(.bottom, 24)
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("World", systemImage: "sparkles") }

            DailyActionsView()
                .tabItem { Label("Care", systemImage: "leaf") }

            EmotionLakeView()
                .tabItem { Label("Lake", systemImage: "drop") }

            JournalView()
                .tabItem { Label("Journal", systemImage: "book.closed") }

            SettingsView()
                .tabItem { Label("More", systemImage: "ellipsis.circle") }
        }
        .tint(Color(red: 0.30, green: 0.48, blue: 0.46))
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text("慢慢回来")
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))
            Text("你不需要一直赢。你可以慢慢回来。")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 12)
    }

    private var restorationCard: some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("World Warmth")
                        .font(.headline)
                    Spacer()
                    Text("\(viewModel.restoration)%")
                        .font(.headline.monospacedDigit())
                        .foregroundStyle(Color(red: 0.34, green: 0.48, blue: 0.45))
                }

                ProgressView(value: viewModel.restorationFraction)
                    .tint(Color(red: 0.82, green: 0.56, blue: 0.36))

                Text("Restoration grows through small care, honest feelings, journaling, and rest.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var messageCard: some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 10) {
                Label("Message from the world", systemImage: "house.and.flag")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color(red: 0.30, green: 0.44, blue: 0.43))

                Text(viewModel.lastGentleMessage.isEmpty ? viewModel.currentWorldMessage : viewModel.lastGentleMessage)
                    .font(.title3.weight(.medium))
                    .foregroundStyle(Color(red: 0.20, green: 0.25, blue: 0.26))
                    .fixedSize(horizontal: false, vertical: true)

                NavigationLink {
                    RestView()
                } label: {
                    Label("I need rest today", systemImage: "moon")
                }
                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.42, green: 0.46, blue: 0.62)))
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(GameViewModel())
}
