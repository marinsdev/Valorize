import SwiftUI

struct RegisterView: View {
    @State private var currentStep = 0
    @State private var selectedOption: String? = nil

    // Dados essenciais do formulário
    @State private var nome: String = ""
    @State private var email: String = ""
    @State private var senha: String = ""

    private let steps = [
        "Qual é o seu principal objetivo financeiro?",
        "Por que você quer usar o Valorize?",
        "Como você gostaria de acompanhar suas finanças?",
        "Agora, crie sua conta"
    ]

    private let options = [
        ["Quitar minhas contas", "Conquistar um objetivo", "Me organizar melhor"],
        ["Ter maior controle do meu dinheiro", "Reduzir gastos", "Aprender a investir"],
        ["Acompanhar por relatórios", "Receber dicas automáticas", "Definir metas mensais"]
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer(minLength: 60)

                // Cabeçalho (logo e nome)
                HStack(spacing: 14) {
                    Image("logo_valorize")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 38, height: 60)

                    Text("VALORIZE")
                        .font(.system(size: 32, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(4)
                }

                // Pergunta da etapa atual
                Text(steps[currentStep])
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)

                // Etapas de perguntas e formulário
                Group {
                    if currentStep < 3 {
                        // Etapas com perguntas
                        VStack(spacing: 16) {
                            ForEach(options[currentStep], id: \.self) { option in
                                Button {
                                    selectedOption = option
                                } label: {
                                    Text(option)
                                        .font(.system(size: 18, weight: .medium, design: .rounded))
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 14)
                                        .background(
                                            RoundedRectangle(cornerRadius: 20)
                                                .fill(selectedOption == option ?
                                                      Color.blue.opacity(0.7) : Color.white.opacity(0.1))
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(selectedOption == option ?
                                                        Color.blue : Color.white.opacity(0.2), lineWidth: 2)
                                        )
                                }
                            }
                        }
                        .padding(.horizontal, 24)

                    } else {
                        // Etapa final: formulário de cadastro
                        VStack(spacing: 16) {
                            TextField("Nome completo", text: $nome)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                                .foregroundColor(.white)

                            TextField("E-mail", text: $email)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                                .foregroundColor(.white)

                            SecureField("Senha", text: $senha)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 24)
                    }
                }

                Spacer()

                // Indicadores de página
                HStack(spacing: 8) {
                    ForEach(0..<steps.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentStep ? Color.blue : Color.white.opacity(0.3))
                            .frame(width: 10, height: 10)
                    }
                }

                // Botões de navegação
                HStack(spacing: 20) {
                    if currentStep > 0 {
                        Button("Voltar") {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentStep -= 1
                                selectedOption = nil
                            }
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: 120)
                        .padding(.vertical, 12)
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(25)
                    }

                    Button(currentStep < steps.count - 1 ? "Próximo" : "Finalizar") {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            if currentStep < steps.count - 1 {
                                currentStep += 1
                                selectedOption = nil
                            } else {
                                cadastrarUsuario()
                            }
                        }
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: currentStep > 0 ? 160 : .infinity)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .cornerRadius(25)
                    .shadow(color: Color.blue.opacity(0.4), radius: 8, x: 0, y: 4)
                }
                .padding(.bottom, 60)
            }
            .padding(.horizontal, 24)
        }
    }

    // Simula o processo de finalização do cadastro
    private func cadastrarUsuario() {
        print("Cadastro finalizado:")
        print("Nome: \(nome)")
        print("Email: \(email)")
        print("Senha: \(senha)")
        print("Perfil: \(selectedOption ?? "não selecionado")")
    }
}

#Preview {
    RegisterView()
}

