//
//  InformationTicket.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI
import MapKit

struct InformationTicketView: View {
    let ticketsVewModel: TicketsViewModel
    let ticketID: UUID

    @Environment(\.dismiss) private var dismiss
    @State private var confirmation = false
    @State private var confimSupp = false
    @State private var camera: MapCameraPosition = .automatic

    var body: some View {
        if let ticket = ticketsVewModel.ticket(withId: ticketID) {
            contenu(ticket)
        } else {
            Text("settings.notFound").foregroundStyle(.secondary)
        }
    }

    private func contenu(_ ticket: Ticket) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                entete(ticket)
                carteDescription(ticket)
                carteLocalisation(ticket)

                Button(role: .destructive) {
                    confimSupp = true
                } label: {
                    Label("settings.delete", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("settings.information")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("settings.modifier") {
                    confirmation = true
                }
            }
        }
        .sheet(isPresented: $confirmation) {
            FormulaireView(ticket: ticket) { ticketModif in
                ticketsVewModel.modifierTicket(ticketModif)
            }
        }
        .alert("settings.deleteTitle", isPresented: $confimSupp) {
            Button("settings.cancel", role: .cancel) {}
            Button("settings.delete", role: .destructive) {
                ticketsVewModel.supprimer(id: ticketID)
                dismiss()
            }
        } message: {
            Text("settings.deleteMessage")
        }
    }

    private func entete(_ ticket: Ticket) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: ticket.categorie.icone)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 54, height: 54)
                    .background(
                        Color("PrimaryColor").gradient,
                        in: RoundedRectangle(cornerRadius: 16)
                    )
                Text(ticket.categorie.libelle)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
            }

            Text(ticket.titre)
                .font(.title2.bold())

            HStack(spacing: 8) {
                PastilleView(
                    texte: Text(ticket.statut.libelle),
                    couleur: ticket.statut.couleur
                )
                PastilleView(
                    texte: Text(ticket.priorite.libelle),
                    couleur: ticket.priorite.couleur
                )
            }

            Label {
                Text(
                    ticket.dateCreation,
                    format: .dateTime.day().month(.wide).year().hour().minute()
                )
            } icon: {
                Image(systemName: "calendar")
            }
            .font(.footnote)
            .foregroundStyle(.secondary)
        }
        .styleCarte()
    }

    private func carteDescription(_ ticket: Ticket) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("settings.description")
                .font(.headline)
            if ticket.description.isEmpty {
                Text("settings.noDescription")
                    .foregroundStyle(.secondary)
            } else {
                Text(ticket.description)
            }
        }
        .styleCarte()
    }

    private func carteLocalisation(_ ticket: Ticket) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("settings.location")
                .font(.headline)

            if let latitude = ticket.latitude, let longitude = ticket.longitude
            {
                Map(position: $camera) {
                    Marker(
                        ticket.titre,
                        coordinate: CLLocationCoordinate2D(
                            latitude: latitude,
                            longitude: longitude
                        )
                    )
                }
                .frame(height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 14))

                Text(
                    "settings.location.coords \(String(format: "%.4f", latitude)) \(String(format: "%.4f", longitude))"
                )
                .font(.footnote)
                .foregroundStyle(.secondary)
            } else {
                Label("settings.location.notOnMap", systemImage: "map")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            if !ticket.emplacement.isEmpty {
                Label(ticket.emplacement, systemImage: "building.2")
            }
        }
        .styleCarte()
    }
}

#Preview {
    let ticketsVM = TicketsViewModel()
    let userID = UUID()
    ticketsVM.reinitialiser(de: userID)
    return NavigationStack {
        InformationTicketView(
            ticketsVewModel: ticketsVM,
            ticketID: ticketsVM.demandeUtilisateur(userID)[0].id
        )
    }
}
