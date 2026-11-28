//
//  ConnexionView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import SwiftUI

struct ConnexionView: View {
    let utilisateursViewModel: UtilisateursViewModel
    @AppStorage(Cle.utilisateurConnecteID) private var userConnecteID = ""
    @State private var courriel = ""
    @State private var mdp = ""
    @State private var affichageErreur = false
    
    var body: some View {
        NavigationStack {
            Form{
                Section{
                    TextField("settings.login.email", text: $courriel)
                    SecureField("settings.login.password", text: $mdp)
                } header: {
                    BanniereView(icone: "wrench.and.screwdriver.fill",
                                 titre: "settings.appName",
                                 sousTitre: "settings.login.tagline")
                }
                
                if affichageErreur{
                    Section{
                        Label(
                            Erreurs.idsInvalides.message,
                            systemImage: "exclamationmark.circle"
                        )
                        .foregroundStyle(.red)
                    }
                }
                
                Section {
                    Button {
                        connexion()
                    } label: {
                        Text("settings.login.button")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
                
                Section{
                    NavigationLink("settings.login.createAccount") {
                        InscriptionView(
                            utilisateursViewModel: utilisateursViewModel
                        )
                    }
                }
            }
            .navigationTitle("settings.login.title")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    private func connexion() {
        if let user = utilisateursViewModel.connecter(
            courriel: courriel,
            mdp: mdp
        ) {
            affichageErreur = false
            userConnecteID = user.id.uuidString
        }else {
            affichageErreur = true
        }
    }
}


#Preview {
    ConnexionView(utilisateursViewModel: UtilisateursViewModel())
}
