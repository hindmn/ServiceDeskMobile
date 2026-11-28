//
//  InscriptionView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import SwiftUI

struct InscriptionView: View {
    let utilisateursViewModel: UtilisateursViewModel
    @AppStorage(Cle.utilisateurConnecteID) private var userConnecteID = ""
    @State private var prenom = ""
    @State private var nom = ""
    @State private var courriel = ""
    @State private var mdp = ""
    @State private var confirmation = ""
    @State private var erreur: Erreurs?
    
    var body: some View {
        Form{
            Section{
                TextField("settings.signup.firstName", text: $prenom)
                TextField("settings.signup.lastName", text: $nom)
            } header: {
                VStack(alignment: .leading, spacing: 12) {
                    BanniereView(icone: "person.crop.circle.badge.plus",
                                 titre: "settings.signup.title",
                                 sousTitre: "settings.signup.tagline")
                    Text("settings.signup.identity")
                }
            }
            
            Section("settings.signup.account"){
                TextField("settings.login.email", text: $courriel)
                SecureField("settings.login.password", text: $mdp)
                SecureField(
                    "settings.signup.confirmPassword",
                    text: $confirmation
                )
            }
            if let erreur{
                Section{
                    Label(erreur.message, systemImage: "exclamationmark.circle")
                        .foregroundStyle(.red)
                }
            }
            
            Section {
                Button {
                    nouveauCompte()
                } label: {
                    Text("settings.signup.button")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
        }
        .navigationTitle("settings.signup.title")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func nouveauCompte() {
        erreur = utilisateursViewModel.validationInscription(
            prenom: prenom, nom: nom, courriel: courriel, mdp: mdp, confirm: confirmation)
        guard erreur == nil else {return }
        let nouveau = utilisateursViewModel.nouveauCompte(
            prenom: prenom,
            nom: nom,
            courriel: courriel,
            mdp: mdp
        )
        userConnecteID = nouveau.id.uuidString
    }
}

#Preview {
    NavigationStack {
        InscriptionView(utilisateursViewModel: UtilisateursViewModel())
    }
}
