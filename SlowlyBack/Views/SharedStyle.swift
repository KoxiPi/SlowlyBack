import SwiftUI

extension LinearGradient {
    static var slowlyBackBackground: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.94, green: 0.91, blue: 0.86),
                Color(red: 0.83, green: 0.90, blue: 0.91),
                Color(red: 0.79, green: 0.82, blue: 0.89)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

struct SoftCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(16)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(Color.white.opacity(0.34), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.06), radius: 18, x: 0, y: 10)
    }
}

struct GentleButtonStyle: ButtonStyle {
    var fill = Color(red: 0.36, green: 0.52, blue: 0.50)

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.callout.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
            .background(fill.opacity(configuration.isPressed ? 0.76 : 0.96))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeOut(duration: 0.18), value: configuration.isPressed)
    }
}

struct ScreenBackground<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            LinearGradient.slowlyBackBackground.ignoresSafeArea()
            content
        }
    }
}

extension Date {
    var gentleDateString: String {
        formatted(date: .abbreviated, time: .omitted)
    }
}
