//
//  ContentView.swift
//  Valorize
//
//  Created by Gisele Marins de Oliveira on 15/12/25.
//

import SwiftUI
import CoreData
import Lottie
struct LoginView: View {
    @State private var email: String = ""
        @State private var password: String = ""
        @State private var showContent = false
        
        var body: some View {
            ZStack {
                // Fundo preto
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 28) {
                    Spacer(minLength: 100)
                    
                    // ✨ LOGO + TEXTO "Entrar" lado a lado
                    HStack(spacing: 8) {
                        LottieView(name: "logo", loopMode: .loop)
                                        .frame(width: 95, height: 95)

                        Text("Entrar")
                            .font(.system(size: 36, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .tracking(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading) // 👈 empurra o conjunto para a esquerd
                    .padding(.horizontal, 24)                       // 👈 controla o quanto da margem esquerda
                    .padding(.bottom, 10)
                    .transition(.opacity)
                    
                    // Subtítulo
                    Text("Acesse sua conta para continuar")
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .foregroundColor(.white.opacity(0.7))
                        .opacity(showContent ? 1 : 0)
                        .animation(.easeOut(duration: 1.2).delay(0.1), value: showContent)
                    
                    // Campos de entrada
                    VStack(spacing: 16) {
                        TextField("E‑mail", text: $email)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                            .foregroundColor(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
                            )

                        SecureField("Senha", text: $password)
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(12)
                            .foregroundColor(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
                            )
                    }
                    .padding(.horizontal, 24)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeOut(duration: 1.2).delay(0.2), value: showContent)
                    
                    // Botão principal
                    Button {
                        print("Entrar pressionado")
                    } label: {
                        Text("Entrar")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.blue)
                            .cornerRadius(30)
                            .shadow(color: Color.blue.opacity(0.4),
                                    radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 10)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeOut(duration: 1.2).delay(0.3), value: showContent)
                    
                    // Link "Criar nova conta"
                    Button {
                        print("Criar conta pressionado")
                    } label: {
                        Text("Criar nova conta")
                            .font(.system(size: 15, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                            .underline()
                    }
                    .padding(.top, 12)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeOut(duration: 1.2).delay(0.4), value: showContent)
                    
                    Spacer()
                }
                .padding(.horizontal, 24)
            }
            .onAppear {
                showContent = true
            }
        }
    }

    #Preview {
        LoginView()
    }

