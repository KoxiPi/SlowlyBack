import SwiftUI

struct RestView: View {
    @EnvironmentObject private var viewModel: GameViewModel
    @State private var didRest = false

    var body: some View {
        ScreenBackground {
            VStack(spacing: 22) {
                Spacer()

                Image(systemName: "moon.stars")
                    .font(.system(size: 64))
                    .foregroundStyle(Color(red: 0.42, green: 0.46, blue: 0.62))
                    .symbolEffect(.pulse, value: didRest)

                VStack(spacing: 10) {
                    Text("I need rest today")
                        .font(.largeTitle.weight(.bold))
                        .multilineTextAlignment(.center)

                    Text(didRest ? viewModel.lastGentleMessage : "You can choose rest without explaining yourself.")
                        .font(.title3)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 18)
                }

                Button {
                    viewModel.chooseRestToday()
                    didRest = true
                } label: {
                    Label("Rest is part of returning", systemImage: "heart")
                }
                .buttonStyle(GentleButtonStyle(fill: Color(red: 0.42, green: 0.46, blue: 0.62)))
                .padding(.horizontal, 24)

                Spacer()
                WorldView(progress: viewModel.restoration, height: 220)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
            }
            .foregroundStyle(Color(red: 0.18, green: 0.25, blue: 0.26))
        }
        .navigationTitle("Rest")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    RestView()
        .environmentObject(GameViewModel())
}
