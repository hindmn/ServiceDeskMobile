//
//  StatutTicket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

/// Statut d'un ticket.
enum StatutTicket: String, Codable, CaseIterable, Identifiable {
    case nouveau
    case enCours
    case resolu
    case ferme

    var id: String { rawValue }

    /// Texte affiché à l'écran.
    var libelle: LocalizedStringKey {
        switch self {
        case .nouveau: return "settings.status.nouveau"
        case .enCours: return "settings.status.enCours"
        case .resolu: return "settings.status.resolu"
        case .ferme: return "settings.status.ferme"
        }
    }

    /// Texte affiché à l'écran, au pluriel.
    var libellePluriel: LocalizedStringKey {
        switch self {
        case .nouveau: return "settings.status.plural.nouveaux"
        case .enCours: return "settings.status.plural.enCours"
        case .resolu: return "settings.status.plural.resolus"
        case .ferme: return "settings.status.plural.ferme"
        }
    }
}
