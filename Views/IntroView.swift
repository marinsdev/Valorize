import SwiftUI
import Lottie

struct IntroView: View {
    @State private var currentStep = 0

    let steps = [
        ("Controle suas finanças",
         "O Valorize ajuda você a registrar e acompanhar seus gastos e ganhos, mantendo suas finanças sempre em ordem."),
        ("Aprenda com inteligência",
         "Nosso assistente usa inteligência artificial para gerar dicas e insights personalizados sobre seus hábitos financeiros."),
        ("Cresça com confiança",
         "Acompanhe relatórios, defina metas e construa uma relação saudável com o seu dinheiro.")
    ]

    var body: some View {
        ZStack {
            // Fundo escuro
            Color.black.ignoresSafeArea()

            VStack(spacing: 60) {
                Spacer(minLength: 60)

                // Cabeçalho com logo animado
                HStack(spacing: 0) {
                    LottieView(name: "logo", loopMode: .loop)
                        .frame(width: 95, height: 95)

                    Text("VALORIZE")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading) // 👈 empurra o conjunto para a esquerda
                .padding(.horizontal, 24)                       // 👈 controla o quanto da margem esquerda
                .padding(.bottom, 10)
                .transition(.opacity)

                // Título da etapa
                Text(steps[currentStep].0)
                    .font(.system(size: 26, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .transition(.opacity)
                    .id(currentStep)

                // Descrição da etapa
                Text(steps[currentStep].1)
                    .font(.system(size: 17, weight: .regular, design: .rounded))
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .transition(.opacity)
                    .id("desc_\(currentStep)")

                Spacer()

                // Indicadores de página
                HStack(spacing: 8) {
                    ForEach(0..<steps.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentStep ? Color.blue : Color.white.opacity(0.3))
                            .frame(width: 10, height: 10)
                    }
                }
                .padding(.bottom, 10)

                // Botão "Próximo" / "Começar agora"
                Button {
                    if currentStep < steps.count - 1 {
                        withAnimation(.easeInOut(duration: 0.6)) {
                            currentStep += 1
                        }
                    } else {
                        print("Final da explicação — continue o fluxo aqui.")
                    }
                } label: {
                    Text(currentStep < steps.count - 1 ? "Próximo" : "Começar agora")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: 220)
                        .padding(.vertical, 14)
                        .background(Color.blue)
                        .cornerRadius(30)
                        .shadow(color: Color.blue.opacity(0.4),
                                radius: 8, x: 0, y: 4)
                }
                .padding(.bottom, 60)
            }
            .padding(.horizontal, 24)
            .animation(.easeInOut, value: currentStep)
        }
    }
}

#Preview {
    IntroView()
}
