//
//  ContentView.swift
//  Valorize
//
//  Created by Gisele Marins de Oliveira on 15/12/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @State private var showContent = false   // controla a animação de aparecer

    var body: some View {
        ZStack {
            // Fundo preto
            Color.black.ignoresSafeArea()

            VStack {
                Spacer(minLength: 80)

                // BLOCO SUPERIOR: Logo + texto + frase
                VStack(spacing: 8) {
                    // HStack = logo + VALORIZE lado a lado
                    HStack(spacing: 16) {
                        Image("logo_valorize")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 48, height: 50)

                        Text("VALORIZE")
                            .font(.system(size: 42, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                            .tracking(4)
                    }

                    // Frase logo abaixo do valorize
                    Text("Controle e inteligência financeira")
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .foregroundColor(.white.opacity(0.85))
                        .tracking(1.5)
                }

                Spacer()

                // BOTÃO AZUL
                Button {
                    print("Começar pressionado")
                } label: {
                    Text("Começar")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: 220)
                        .padding(.vertical, 14)
                        .background(Color.blue)
                        .cornerRadius(30)
                        .shadow(color: Color.blue.opacity(0.5),
                                radius: 8, x: 0, y: 4)
                }
                .padding(.bottom, 12)

                // 🔹 Texto abaixo do botão
                Button {
                    print("Ir para tela de login")
                } label: {
                    Text("Já tem uma conta? Clique aqui para acessar")
                        .font(.system(size: 15, weight: .regular, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .underline(true, color: .white.opacity(0.6))
                }
                .padding(.bottom, 50)

            }
            .padding(.horizontal, 24)
            // --- Animação única para tudo ---
            .opacity(showContent ? 1 : 0)
            .scaleEffect(showContent ? 1 : 0.97)
            .animation(.easeOut(duration: 1.2), value: showContent)
        }
        // Dispara a animação quando a tela aparecer
        .onAppear {
            showContent = true
        }
    }
}

#Preview {
    ContentView()
}

