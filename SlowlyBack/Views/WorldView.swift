import SpriteKit
import SwiftUI

struct WorldView: View {
    let progress: Int
    var height: CGFloat = 320
    @State private var scene = WorldScene(progress: 0)

    var body: some View {
        SpriteView(scene: scene, options: [.allowsTransparency])
            .frame(height: height)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(Color.white.opacity(0.28), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.10), radius: 24, x: 0, y: 12)
            .onAppear {
                scene.restorationProgress = progress
            }
            .onChange(of: progress) { _, newValue in
                scene.restorationProgress = newValue
            }
            .accessibilityLabel("Restoring inner world")
    }
}

#Preview {
    WorldView(progress: 62)
        .padding()
        .background(LinearGradient.slowlyBackBackground)
}
