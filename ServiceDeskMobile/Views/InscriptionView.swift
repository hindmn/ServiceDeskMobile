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
            Section("settings.signup.identity"){
                TextField("settings.signup.firstName", text: $prenom)
                TextField("settings.signup.lastName", text: $nom)
            }
            Section("settings.signup.account"){
                TextField("settings.login.email", text: $courriel)
                SecureField("settings.login.password", text: $mdp)
                SecureField("settings.signup.confirmPassword", text: $confirmation)
            }
            if let erreur{
                Section{
                    Label(erreur.message, systemImage: "exclamationmark.circle")
                        .foregroundStyle(.red)
                }
            }
            Section {
                Button("settings.signup.button"){
                    nouveauCompte()
                }.frame(maxWidth: .infinity)
            }
        }
        .navigationTitle("settings.signup.title")
    }
    
    private func nouveauCompte() {
        erreur = utilisateursViewModel.validationInscription(
            prenom: prenom, nom: nom, courriel: courriel, mdp: mdp, confirm: confirmation)
        guard erreur == nil else {return }
        let nouveau = utilisateursViewModel.nouveauCompte(prenom: prenom, nom: nom, courriel: courriel, mdp: mdp)
        userConnecteID = nouveau.id.uuidString
    }
}

#Preview {
    NavigationStack {
       InscriptionView(utilisateursViewModel: UtilisateursViewModel())
    }
}
