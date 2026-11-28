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
    @State private var utilisateursViewModel = UtilisateursViewModel()
    @AppStorage(Cle.modeSombre) private var modeSombre = false
    @AppStorage(Cle.langue) private var langue: Langue = .francais
    @AppStorage(Cle.utilisateurConnecteID) private var utilisateurConnecteeID = ""
    
    var body: some Scene {
        WindowGroup {
            Group {
                if let utilisateur = utilisateursViewModel.utilisateur(wID: utilisateurConnecteeID) {
                    ContentView(utilisateur: utilisateur, ticketsViewModel: ticketsViewModel, utilisateurVM: utilisateursViewModel)
                }else {
                    ConnexionView(utilisateursViewModel: utilisateursViewModel)
                }
            }
            .preferredColorScheme(modeSombre ? .dark : .light)
            .environment(\.locale, Locale(identifier: langue.rawValue))
        }
    }
}

