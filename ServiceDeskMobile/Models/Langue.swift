//
//  Langue.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import SwiftUI

enum Langue: String, CaseIterable, Identifiable {
    case francais = "fr-CA"
    case anglais = "en"
    
    var id: String {rawValue}
    
    var libelle: LocalizedStringKey {
        switch self {
        case .francais:
            return "language.french"
        case .anglais:
            return "language.english"
        }
    }
}
