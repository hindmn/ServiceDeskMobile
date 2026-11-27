//
//  PrioriteTicket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

/// Priorité d'un ticket, de la moins urgente à la plus urgente.
enum PrioriteTicket: Int, Codable, CaseIterable, Identifiable, Comparable {
    case basse = 0
    case moyenne = 1
    case haute = 2
    case critique = 3

    var id: Int { rawValue }

    /// Texte affiché à l'écran.
    var libelle: LocalizedStringKey {
        switch self {
        case .basse: return "settings.priority.basse"
        case .moyenne: return "settings.priority.moyenne"
        case .haute: return "settings.priority.haute"
        case .critique: return "settings.priority.critique"
        }
    }

    static func < (gauche: PrioriteTicket, droite: PrioriteTicket) -> Bool {
        gauche.rawValue < droite.rawValue
    }
}
