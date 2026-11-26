//
//  ServiceDeskMobileApp.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-15.
//

import SwiftUI

@main
struct ServiceDeskMobileApp: App {
    @State private var ticketsViewModel = TicketsViewModel()
    @AppStorage(Cle.modeSombre) private var modeSombre = false
    @AppStorage(Cle.langue) private var langue: Langue = .francais
    
    var body: some Scene {
        WindowGroup {
            ContentView(
                ticketsViewModel: ticketsViewModel
            )
            .preferredColorScheme(modeSombre ? .dark : .light)
            .environment(\.locale, Locale(identifier: langue.rawValue))
        }
    }
}
