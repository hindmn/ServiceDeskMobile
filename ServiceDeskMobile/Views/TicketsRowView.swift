//
//  TicketsRowView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI

struct TicketsRowView: View {
    let ticket: Ticket

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: ticket.categorie.icone).font(.title3)
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(
                    Color("PrimaryColor").gradient,
                    in: RoundedRectangle(cornerRadius: 14)
                )

            VStack(alignment: .leading, spacing: 6) {
                Text(ticket.titre)
                    .font(.headline)
                    .lineLimit(2)

                Text(
                    "settings.row \(Text(ticket.categorie.libelle)) \(Text(ticket.priorite.libelle))"
                )
                .font(.subheadline)
                .foregroundStyle(
                    ticket.priorite == .critique ? .red : .secondary
                )

                HStack(spacing: 8) {
                    PastilleView(
                        texte: Text(ticket.statut.libelle),
                        couleur: ticket.statut.couleur
                    )
                    if !ticket.emplacement.isEmpty {
                        Label(
                            ticket.emplacement,
                            systemImage: "mappin.and.ellipse"
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                    }
                }
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    List {
        TicketsRowView(ticket: DonneesDemo.tickets(proprietaire: UUID())[0])
        TicketsRowView(ticket: DonneesDemo.tickets(proprietaire: UUID())[2])
    }
}
