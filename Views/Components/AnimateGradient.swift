import SwiftUI

struct AnimatedGradient: ViewModifier {
    @State private var start = UnitPoint.leading
    @State private var end = UnitPoint.trailing
    let colors: [Color]
    let duration: Double

    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(colors: colors, startPoint: start, endPoint: end)
                    .animation(
                        .linear(duration: duration)
                        .repeatForever(autoreverses: true),
                        value: start
                    )
                    .mask(content)
            )
            .onAppear {
                start = .topLeading
                end = .bottomTrailing
            }
    }
}

extension View {
    func animatedGradient(colors: [Color], duration: Double = 3.0) -> some View {
        modifier(AnimatedGradient(colors: colors, duration: duration))
    }
}
