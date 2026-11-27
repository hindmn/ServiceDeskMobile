//
//  CategorieTicket.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

/// Catégorie d'un ticket de support.
enum CategorieTicket: String, Codable, CaseIterable, Identifiable {
    case materiel
    case logiciel
    case reseau
    case compteUtilisateur
    case imprimante
    case autre

    var id: String { rawValue }

    /// Texte affiché à l'écran.
    var libelle: LocalizedStringKey {
        switch self {
        case .materiel: return "settings.category.materiel"
        case .logiciel: return "settings.category.logiciel"
        case .reseau: return "settings.category.reseau"
        case .compteUtilisateur: return "settings.category.compteUtilisateur"
        case .imprimante: return "settings.category.imprimante"
        case .autre: return "settings.category.autre"
        }
    }

    /// Nom du SF Symbol associé à la catégorie.
    var icone: String {
        switch self {
        case .materiel: return "desktopcomputer"
        case .logiciel: return "apps.iphone"
        case .reseau: return "wifi"
        case .compteUtilisateur: return "person.crop.circle"
        case .imprimante: return "printer"
        case .autre: return "ellipsis.circle"
        }
    }
    
}
