//
//  Validation.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI

extension Ticket {
    var ticketValide: Bool {
        !titre.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
