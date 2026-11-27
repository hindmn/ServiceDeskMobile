//
//  Utilisateur.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import Foundation

struct Utilisateur: Identifiable, Codable {
    let id: UUID
    var prenom: String
    var nom: String
    let courriel: String
    var motDePasse: String

    init(
        id: UUID = UUID(),
        prenom: String,
        nom: String,
        courriel: String,
        motDePasse: String
    ) {
        self.id = id
        self.prenom = prenom
        self.nom = nom
        self.courriel = courriel
        self.motDePasse = motDePasse
    }
}
