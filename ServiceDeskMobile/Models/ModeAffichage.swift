//
//  ModeAffichage.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import SwiftUI

enum ModeAffichage: String, CaseIterable, Identifiable {
    case liste
    case carte

    var id: String { rawValue }

    var libelle: LocalizedStringKey {
        switch self {
        case .liste: return "settings.mode.list"
        case .carte: return "settings.mode.map"
        }
    }
}
