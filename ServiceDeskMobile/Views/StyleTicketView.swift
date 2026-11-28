//
//  StyleTicket.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import SwiftUI

extension StatutTicket {
    var couleur: Color {
        switch self {
        case .nouveau: return .blue
        case .enCours: return .orange
        case .resolu: return .green
        case .ferme: return .gray
        }
    }
    
    var icone: String {
        switch self {
        case .nouveau: return "sparkles"
        case .enCours: return "hammer.fill"
        case .resolu: return "checkmark.circle.fill"
        case .ferme: return "lock.fill"
        }
    }
}

extension PrioriteTicket {
    var couleur: Color {
        switch self {
        case .basse: return .gray
        case .moyenne: return .teal
        case .haute: return .orange
        case .critique: return .red
        }
    }
}

struct PastilleView: View {
    let texte: Text
    let couleur: Color
    
    var body: some View {
        texte.font(.caption.weight(.semibold))
            .foregroundStyle(couleur)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(couleur.opacity(0.15), in: Capsule())
    }
}

extension View {
    func styleCarte() -> some View {
        self.padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

struct BanniereView: View {
    let icone: String
    let titre: LocalizedStringKey
    let sousTitre: LocalizedStringKey
    
    var body: some View {
        VStack(spacing: 10){
            Image(systemName: icone)
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(Color("PrimaryColor"))
                .frame(width: 72, height: 72)
                .background(.white, in: Circle())
            
            Text(titre).font(.title2.bold())
            Text(sousTitre)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .opacity(0.9)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal)
        .background(Color("PrimaryColor").gradient, in: RoundedRectangle(cornerRadius: 24))
        .padding(.bottom, 8)
    }
}
