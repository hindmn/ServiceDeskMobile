//
//  CarteTicketsView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-28.
//
import MapKit
import SwiftUI

struct CarteTicketsView: View {
    let ticketsVewModel: TicketsViewModel
    let utilisateurID: UUID
    @State private var camera: MapCameraPosition = .automatic
    @State private var selection: UUID?

    
    private var ticketsSurCarte: [Ticket] {
        ticketsVewModel.ticketsCarte(de: utilisateurID)
    }

    private var ticketSelectionne: Ticket? {
        guard let selection else { return nil }
        return ticketsSurCarte.first { $0.id == selection }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Map(position: $camera, selection: $selection) {
                UserAnnotation()

                ForEach(ticketsSurCarte) { ticket in
                    if let latitude = ticket.latitude, let longitude = ticket.longitude {
                        Marker(
                            ticket.titre,
                            systemImage: ticket.categorie.icone,
                            coordinate: CLLocationCoordinate2D(latitude: latitude,
                                                               longitude: longitude)
                        )
                        .tint(ticket.statut.couleur)
                        .tag(ticket.id)
                    }
                }
            }
            .mapControls {
                MapUserLocationButton()
            }

            if ticketsSurCarte.isEmpty {
                Label("settings.map.empty", systemImage: "map")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .styleCarte()
                    .padding()
            }

            if let ticket = ticketSelectionne {
                fiche(ticket)
                    .padding()
            }
        }
    }

    private func fiche(_ ticket: Ticket) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                Text(ticket.titre)
                    .font(.headline)
                    .lineLimit(2)
                Spacer()
                Button {
                    selection = nil
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .accessibilityLabel("settings.close")
            }

            HStack(spacing: 8) {
                PastilleView(texte: Text(ticket.statut.libelle),
                             couleur: ticket.statut.couleur)
                PastilleView(texte: Text(ticket.priorite.libelle),
                             couleur: ticket.priorite.couleur)
            }

            if !ticket.emplacement.isEmpty {
                Label(ticket.emplacement, systemImage: "building.2")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            NavigationLink(value: ticket.id) {
                Label("settings.map.seeDetail", systemImage: "chevron.right")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .styleCarte()
    }
}

#Preview {
    let ticketsVM = TicketsViewModel()
    let userID = UUID()
    ticketsVM.reinitialiser(de: userID)
    return NavigationStack {
        CarteTicketsView(ticketsVewModel: ticketsVM, utilisateurID: userID)
    }
}
