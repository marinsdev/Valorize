//
//  ValorizeApp.swift
//  Valorize
//
//  Created by Gisele Marins de Oliveira on 16/12/25.
//

import SwiftUI

@main
struct ValorizeApp: App {
    @StateObject private var session = SessionManager()
    
    var body: some Scene {
        WindowGroup {
            if session.isLoggedIn{
                HomeView().environmentObject(session)
            }
        }
    }
}
