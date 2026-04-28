import SwiftUI

struct DailyActionsView: View {
    @EnvironmentObject private var viewModel: GameViewModel

    var body: some View {
        NavigationStack {
            ScreenBackground {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Daily Tiny Actions")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))

                        Text("Choose only what feels possible. Nothing here is a test.")
                            .font(.body)
                            .foregroundStyle(.secondary)

                        ForEach(viewModel.dailyTasks) { task in
                            taskCard(task)
                        }

                        SoftCard {
                            Text(viewModel.lastGentleMessage)
                                .font(.callout.weight(.medium))
                                .foregroundStyle(Color(red: 0.24, green: 0.34, blue: 0.34))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(20)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func taskCard(_ task: TaskItem) -> some View {
        SoftCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(task.title)
                    .font(.headline)
                    .foregroundStyle(Color(red: 0.20, green: 0.25, blue: 0.26))

                Text(task.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Label(task.emotionalMeaning, systemImage: "sparkle")
                    .font(.footnote)
                    .foregroundStyle(Color(red: 0.43, green: 0.38, blue: 0.58))

                Button {
                    viewModel.complete(task)
                } label: {
                    Label(viewModel.isCompleted(task) ? "Gently done" : "Let this warm the world", systemImage: viewModel.isCompleted(task) ? "checkmark" : "leaf")
                }
                .buttonStyle(GentleButtonStyle(fill: viewModel.isCompleted(task) ? .gray : Color(red: 0.36, green: 0.52, blue: 0.50)))
                .disabled(viewModel.isCompleted(task))
            }
        }
    }
}

#Preview {
    DailyActionsView()
        .environmentObject(GameViewModel())
}
