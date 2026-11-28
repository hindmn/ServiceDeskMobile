//
//  ContentView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-15.
//

import SwiftUI

struct ContentView: View {
    let utilisateur: Utilisateur
    let ticketsViewModel: TicketsViewModel
    let utilisateurVM: UtilisateursViewModel
    @State private var sectionSelectionne: Onglet = .accueil
    @AppStorage(Cle.langue) private var langue: Langue = .francais
    
    var body: some View {
        TabView(selection: $sectionSelectionne) {
            AccueilView(
                utilisateur: utilisateur,
                ticketsViewModel: ticketsViewModel,
                sectionSelectionnee: $sectionSelectionne
            ).id(langue)
            .tabItem {
                Label("settings.home", systemImage: "house")
                    .labelStyle(.iconOnly)
            }
            .tag(Onglet.accueil)
            
            TicketView(ticketsVewModel: ticketsViewModel, utilisateurID: utilisateur.id).id(langue)
                .tabItem {
                    Label("settings.ticket", systemImage: "ticket")
                        .labelStyle(.iconOnly)
                }
                .tag(Onglet.tickets)
            
            ParametreView(utilisateur: utilisateur, utlisateurVM: utilisateurVM, ticketsViewModel: ticketsViewModel)
                .id(langue)
            .tabItem {
                Label("settings.title", systemImage: "gearshape")
                    .labelStyle(.iconOnly)
            }
            .tag(Onglet.parametres)
        }

    }
}

#Preview {
    ContentView(
        utilisateur: Utilisateur(prenom: "Hind", nom: "Manouzi", courriel: "test@gmail.com", motDePasse: "1234s"),
        ticketsViewModel: TicketsViewModel(), utilisateurVM: UtilisateursViewModel()
    )
}
