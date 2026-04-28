import SwiftUI

struct EmotionLakeView: View {
    @EnvironmentObject private var viewModel: GameViewModel
    @State private var emotionText = ""

    var body: some View {
        NavigationStack {
            ScreenBackground {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Emotion Lake")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))

                        lakeSurface

                        SoftCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("What are you feeling?")
                                    .font(.headline)

                                TextEditor(text: $emotionText)
                                    .frame(minHeight: 110)
                                    .padding(10)
                                    .scrollContentBackground(.hidden)
                                    .background(Color.white.opacity(0.42))
                                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                                Button {
                                    viewModel.submitEmotion(emotionText)
                                    emotionText = ""
                                } label: {
                                    Label("Let it ripple", systemImage: "drop")
                                }
                                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.32, green: 0.50, blue: 0.58)))
                            }
                        }

                        if let latest = viewModel.emotionNotes.first {
                            responseCard(latest)
                        }

                        ForEach(viewModel.emotionNotes.prefix(6)) { note in
                            noteCard(note)
                        }
                    }
                    .padding(20)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var lakeSurface: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.43, green: 0.63, blue: 0.70),
                            Color(red: 0.62, green: 0.76, blue: 0.75)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 170)

            ForEach(Array(viewModel.emotionNotes.prefix(12).enumerated()), id: \.element.id) { index, _ in
                Circle()
                    .fill(Color.white.opacity(0.26))
                    .frame(width: CGFloat(18 + (index % 4) * 8), height: CGFloat(18 + (index % 4) * 8))
                    .offset(
                        x: CGFloat((index % 5) - 2) * 34,
                        y: CGFloat((index / 5) - 1) * 28
                    )
                    .overlay(Circle().stroke(Color.white.opacity(0.18), lineWidth: 1))
            }

            Text("Every feeling placed here becomes a small light.")
                .font(.callout.weight(.medium))
                .foregroundStyle(.white.opacity(0.92))
                .multilineTextAlignment(.center)
                .padding(24)
        }
        .shadow(color: Color.black.opacity(0.08), radius: 18, x: 0, y: 12)
    }

    private func responseCard(_ note: EmotionNote) -> some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 8) {
                Label("The lake answers", systemImage: "water.waves")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color(red: 0.26, green: 0.42, blue: 0.48))
                Text(note.response)
                    .font(.title3.weight(.medium))
                    .foregroundStyle(Color(red: 0.19, green: 0.26, blue: 0.29))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func noteCard(_ note: EmotionNote) -> some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 8) {
                Text(note.text)
                    .font(.body)
                    .foregroundStyle(Color(red: 0.18, green: 0.24, blue: 0.26))
                Text(note.createdAt.gentleDateString)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    EmotionLakeView()
        .environmentObject(GameViewModel())
}
