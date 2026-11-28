//
//  Validation.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import SwiftUI

extension Ticket {
    var coordonneesExist: Bool {
        latitude != nil && longtitude != nil
    }
    
    var emplacement: String {
        [batiment, local]
            .map{$0.trimmingCharacters(in: .whitespacesAndNewlines)}
            .filter{ !$0.isEmpty}
            .joined(separator: " . ")
    }
    
    var localisation: Bool{
        coordonneesExist || !emplacement.isEmpty
    }
    
    var ticketValid: Bool {
        !titre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && coordonneesExist
    }
}
