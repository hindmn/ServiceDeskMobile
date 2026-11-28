//
//  UtilisateursViewModel.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import SwiftUI
import Observation

@Observable
final class UtilisateursViewModel{
    private(set) var utilisateurs: [Utilisateur] = []
    private let store = JSONStore(nomFichier: "utilisateurs.json")
    
    init() {
        utilisateurs = store.charger([Utilisateur].self) ?? []
    }
    
    func utilisateur(wID id: String) -> Utilisateur? {
        guard let uuid = UUID(uuidString: id) else { return nil }
        return utilisateurs.first {$0.id == uuid}
    }
    
    func connecter(courriel: String, mdp: String) -> Utilisateur? {
        let courrielEntree = textNettoyee(courriel).lowercased()
        return utilisateurs.first{ $0.courriel.lowercased() == courrielEntree && $0.motDePasse == mdp}
    }
    
    func validationInscription(prenom: String, nom: String, courriel: String, mdp: String, confirm: String) -> Erreurs? {
        let champs = [prenom, nom, courriel, mdp, confirm]
        
        if champs.contains(where: {textNettoyee($0).isEmpty}) { return .champsVides }
        if !courrielValide(textNettoyee(courriel)) { return .courrielInvalide }
        if mdp != confirm { return .mdpDifferents}
        if courrielExist(textNettoyee(courriel)) { return .courrielUtilises }
        
        return nil
    }
    
    func nouveauCompte(prenom: String, nom: String, courriel: String, mdp: String) -> Utilisateur {
        let nouveau = Utilisateur(prenom: textNettoyee(prenom), nom: textNettoyee(nom), courriel: textNettoyee(courriel).lowercased(),
                                  motDePasse: mdp)
        utilisateurs.append(nouveau)
        enregistrer()
        return nouveau
    }
    
    private func courrielExist(_ courriel: String) -> Bool {
        utilisateurs.contains{$0.courriel.lowercased() == courriel.lowercased()}
    }
    
    private func courrielValide(_ courriel: String) -> Bool {
        let nbArobases = courriel.filter{$0 == "@"}.count
        guard nbArobases == 1, !courriel.contains(" ") else {return false}
        
        let parties = courriel.split(separator: "@")
        guard parties.count == 2 else {return false}
        let domaine = parties[1]
        return domaine.contains(".") && !domaine.hasPrefix(".") && !domaine.hasSuffix(".")
    }
    
    private func enregistrer() {
        store.sauvegarder(utilisateurs)
    }
    
    private func textNettoyee(_ texte: String) -> String {
        texte.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    func modifierProfil(id: UUID, prenom: String, nom: String) -> Erreurs? {
        let prenomNettoye = textNettoyee(prenom)
        let nomNettoye = textNettoyee(nom)
        guard !prenomNettoye.isEmpty, !nomNettoye.isEmpty else {return .champsVides}
        guard let index = utilisateurs.firstIndex(where: {$0.id == id}) else {return nil}
        utilisateurs[index].prenom = prenomNettoye
        utilisateurs[index].nom = nomNettoye
        enregistrer()
        return nil
    }
    
    func modifierMdp(id: UUID, actual: String, nouveau: String, confirmation: String) -> Erreurs? {
        guard let index = utilisateurs.firstIndex(where: {$0.id == id}) else {return nil}
        if [actual, nouveau, confirmation].contains(where: {$0.isEmpty}) {return .champsVides}
        if utilisateurs[index].motDePasse != actual {return .mdpIncorrect}
        if nouveau != confirmation {return .mdpDifferents}
        utilisateurs[index].motDePasse = nouveau
        enregistrer()
        return nil
    }
}
