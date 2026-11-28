//
//  Ticket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

/// Demande de support informatique.
struct Ticket: Identifiable, Codable, Hashable {
    let id: UUID
    let proprietaireID: UUID
    var titre: String
    var description: String
    var categorie: CategorieTicket
    var priorite: PrioriteTicket
    var statut: StatutTicket
    let dateCreation: Date
    var latitude: Double?
    var longtitude: Double?
    var batiment: String
    var local: String

    init(
        id: UUID = UUID(),
        proprietaireID: UUID,
        titre: String,
        description: String,
        categorie: CategorieTicket,
        priorite: PrioriteTicket,
        statut: StatutTicket = .nouveau,
        dateCreation: Date = Date(),
        latitude: Double? = nil,
        longtitude: Double? = nil,
        batiment: String = "",
        local: String = ""
    ) {
        self.id = id
        self.proprietaireID = proprietaireID
        self.titre = titre
        self.description = description
        self.categorie = categorie
        self.priorite = priorite
        self.statut = statut
        self.dateCreation = dateCreation
        self.latitude = latitude
        self.longtitude = longtitude
        self.batiment = batiment
        self.local = local
    }
}
