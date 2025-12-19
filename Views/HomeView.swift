import SwiftUI
import Lottie

struct HomeView: View {
    @State private var showLogo = false
    @State private var moveLogoLeft = false
    @State private var showLetters = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            let word = "alorize" // parte do texto depois do logo

            HStack(spacing: 8) {
                // LOGO
                LottieView(name: "logo", loopMode: .playOnce)
                    .frame(width: 140, height: 140)
                    .opacity(showLogo ? 1 : 0)
                    .offset(x: moveLogoLeft ? -70 : 0)
                    .animation(.easeInOut(duration: 1), value: moveLogoLeft)
                    .animation(.easeInOut(duration: 0.8), value: showLogo)

                // "aloriza"
                HStack(spacing: 2) {
                    ForEach(Array(word.enumerated()), id: \.offset) { index, letter in
                        Text(String(letter))
                            .font(.system(size: 40, weight: .heavy, design: .rounded))
                            .animatedGradient( // aplica o gradiente animado
                                colors: [
                                    Color(red: 0.0, green: 0.36, blue: 0.75), // azul logo
                                    .white                                     // branco
                                ],
                                duration: 4
                            )
                            .opacity(showLetters ? 1 : 0)
                            .offset(x: showLetters ? -55 : 40)
                            .offset(y: 0)
                            .animation(
                                .easeOut(duration: 0.3)
                                    .delay(Double(index) * 0.15),
                                value: showLetters
                            )
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .onAppear {
            withAnimation { showLogo = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                withAnimation { showLetters = true }
            }
        }
    }
}

#Preview {
    HomeView()
}
