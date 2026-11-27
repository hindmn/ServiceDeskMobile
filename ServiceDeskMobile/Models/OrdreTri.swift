//
//  OrdreTri.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI

enum OrdreTri: String, CaseIterable, Identifiable {
    case plusRecent, plusAncien, croissant, decroissant
    var id: String{rawValue}
    var titre: LocalizedStringKey {
        switch self{
        case .plusRecent: return "settings.sort.newest"
        case .plusAncien: return "settings.sort.oldest"
        case .croissant: return "settings.sort.priorityAsc"
        case .decroissant: return "settings.sort.priorityDesc"
        }
    }
}
