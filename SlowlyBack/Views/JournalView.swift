import SwiftUI

struct JournalView: View {
    @EnvironmentObject private var viewModel: GameViewModel
    @State private var worry = ""
    @State private var helped = ""
    @State private var nextSmallThing = ""

    var body: some View {
        NavigationStack {
            ScreenBackground {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recovery Journal")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))

                        Text("A soft place to notice the day, without turning it into a score.")
                            .font(.body)
                            .foregroundStyle(.secondary)

                        SoftCard {
                            VStack(spacing: 14) {
                                promptField("What worried me today?", text: $worry)
                                promptField("What helped me a little?", text: $helped)
                                promptField("What is one small thing I can do next?", text: $nextSmallThing)

                                Button {
                                    viewModel.saveJournal(
                                        worry: worry,
                                        helped: helped,
                                        nextSmallThing: nextSmallThing
                                    )
                                    worry = ""
                                    helped = ""
                                    nextSmallThing = ""
                                } label: {
                                    Label("Save gently", systemImage: "book")
                                }
                                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.44, green: 0.50, blue: 0.40)))
                            }
                        }

                        ForEach(viewModel.journalEntries.prefix(8)) { entry in
                            entryCard(entry)
                        }
                    }
                    .padding(20)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func promptField(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color(red: 0.24, green: 0.30, blue: 0.30))

            TextField("", text: text, axis: .vertical)
                .lineLimit(2...4)
                .padding(12)
                .background(Color.white.opacity(0.46))
                .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
        }
    }

    private func entryCard(_ entry: JournalEntry) -> some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 10) {
                Text(entry.createdAt.gentleDateString)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                if !entry.worry.isEmpty {
                    Text("Worried: \(entry.worry)")
                }
                if !entry.helped.isEmpty {
                    Text("Helped: \(entry.helped)")
                }
                if !entry.nextSmallThing.isEmpty {
                    Text("Next: \(entry.nextSmallThing)")
                }
            }
            .font(.subheadline)
            .foregroundStyle(Color(red: 0.20, green: 0.26, blue: 0.27))
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    JournalView()
        .environmentObject(GameViewModel())
}
