import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var viewModel: GameViewModel
    @State private var showResetAlert = false
    @State private var showClearJournalAlert = false
    @State private var showClearLakeAlert = false

    var body: some View {
        NavigationStack {
            ScreenBackground {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Settings")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))

                        SoftCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("About this game")
                                    .font(.headline)
                                Text("慢慢回来 / Slowly Back is a quiet recovery game. There are no rankings, no streak loss, no ads, and no pressure to perform. Rest counts as progress.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        SoftCard {
                            VStack(spacing: 12) {
                                Button(role: .destructive) {
                                    showResetAlert = true
                                } label: {
                                    Label("Reset local progress", systemImage: "arrow.counterclockwise")
                                }
                                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.55, green: 0.45, blue: 0.42)))

                                Button(role: .destructive) {
                                    showClearJournalAlert = true
                                } label: {
                                    Label("Clear journal entries", systemImage: "book.closed")
                                }
                                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.50, green: 0.48, blue: 0.42)))

                                Button(role: .destructive) {
                                    showClearLakeAlert = true
                                } label: {
                                    Label("Clear emotion notes", systemImage: "drop")
                                }
                                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.43, green: 0.49, blue: 0.55)))
                            }
                        }
                    }
                    .padding(20)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .alert("Reset restoration?", isPresented: $showResetAlert) {
                Button("Reset", role: .destructive) { viewModel.resetProgress() }
                Button("Keep it", role: .cancel) {}
            } message: {
                Text("This only clears local warmth progress. It does not judge your past days.")
            }
            .alert("Clear journal?", isPresented: $showClearJournalAlert) {
                Button("Clear", role: .destructive) { viewModel.clearJournalEntries() }
                Button("Keep it", role: .cancel) {}
            } message: {
                Text("Your saved journal entries will be removed from this device.")
            }
            .alert("Clear lake?", isPresented: $showClearLakeAlert) {
                Button("Clear", role: .destructive) { viewModel.clearEmotionNotes() }
                Button("Keep it", role: .cancel) {}
            } message: {
                Text("Your saved emotion notes will be removed from this device.")
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(GameViewModel())
}
