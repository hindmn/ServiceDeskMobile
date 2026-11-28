//
//  ModifierMdpView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import SwiftUI

struct ModifierMdpView: View {
    let utilisateurVM: UtilisateursViewModel
    let utilisateurID: UUID
    @Environment(\.dismiss) private var dismiss
    @State private var actuel = ""
    @State private var nouveau = ""
    @State private var confirmation = ""
    @State private var erreur: Erreurs?
    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    SecureField("settings.password.current", text: $actuel)
                }
                Section{
                    SecureField("settings.password.new", text: $nouveau)
                    SecureField("settings.password.confirm", text: $confirmation)
                }
                if let erreur {
                    Section{
                        Label(erreur.message, systemImage: "exclamationmark.circle")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("settings.profile.changePassword")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("button.cancel") { dismiss()}
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("button.save") { enregistrer()}
                }
            }
        }
    }
    private func enregistrer() {
        erreur = utilisateurVM.modifierMdp(id: utilisateurID, actual: actuel, nouveau: nouveau, confirmation: confirmation)
        if erreur == nil { dismiss() }
    }
}

#Preview {
    ModifierMdpView(utilisateurVM: UtilisateursViewModel(), utilisateurID: UUID())
}
