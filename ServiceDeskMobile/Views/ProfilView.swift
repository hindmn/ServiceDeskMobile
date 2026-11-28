//
//  ProfilView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import SwiftUI

struct ProfilView: View {
    let utilisateurVM: UtilisateursViewModel
    let utilisateur: Utilisateur
    @State private var prenom: String
    @State private var nom: String
    @State private var erreur: Erreurs?
    @State private var modifEnregistrer = false
    @State private var afficherModifMdp = false
    
    init(utilisateurVM: UtilisateursViewModel, utilisateur: Utilisateur) {
        self.utilisateurVM = utilisateurVM
        self.utilisateur = utilisateur
        _prenom = State(initialValue: utilisateur.prenom)
        _nom = State(initialValue: utilisateur.nom)
    }
    
    var body: some View {
        Form{
            Section("settings.signup.identity"){
                TextField("settings.signup.firstName", text: $prenom)
                TextField("settings.signup.lastName", text: $nom)
            }
            Section{
                HStack{
                    Text("settings.login.email")
                    Spacer()
                    Text(utilisateur.courriel).foregroundStyle(.secondary)
                }
            } footer: {
                Text("settings.profile.emailFooter")
            }
            if let erreur {
                Section{
                    Label(erreur.message, systemImage: "exclamationmark.circle")
                        .foregroundStyle(.red)
                }
            }
            if modifEnregistrer{
                Section{
                    Label("settings.profile.saved", systemImage: "checkmark.circle")
                        .foregroundStyle(.green)
                }
            }
            Section{
                Button("button.save"){ enregistrerProfil() }
                Button("settings.profile.changePassword") {afficherModifMdp = true }
            }
        }
        .navigationTitle("settings.profile.title")
        .sheet(isPresented: $afficherModifMdp){
            ModifierMdpView(utilisateurVM: utilisateurVM, utilisateurID: utilisateur.id)
        }
    }
    
    private func enregistrerProfil() {
        erreur = utilisateurVM.modifierProfil(id: utilisateur.id, prenom: prenom, nom: nom)
        modifEnregistrer = (erreur == nil)
    }
}

#Preview {
    ProfilView(utilisateurVM: UtilisateursViewModel(), utilisateur: Utilisateur(prenom: "Hind", nom: "Manouzi", courriel: "test@gmail.com", motDePasse: "1234"))
}
