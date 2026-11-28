//
//  Validation.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI

extension Ticket {
    var coordonneesExist: Bool {
        latitude != nil && longitude != nil
    }
    
    var emplacement: String {
        [batiment, local]
            .map{$0.trimmingCharacters(in: .whitespacesAndNewlines)}
            .filter{ !$0.isEmpty}
            .joined(separator: " . ")
    }
    
    var localisationExist: Bool{
        coordonneesExist || !emplacement.isEmpty
    }
    
    var ticketValide: Bool {
        !titre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && localisationExist
    }
}
