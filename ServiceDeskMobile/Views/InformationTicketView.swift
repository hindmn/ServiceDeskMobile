//
//  InformationTicket.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI

struct InformationTicketView: View {
    let ticketsVewModel: TicketsViewModel
    let ticketID: UUID

    @Environment(\.dismiss) private var dismiss
    @State private var confirmation = false
    @State private var confimSupp = false

    var body: some View {
        if let ticket = ticketsVewModel.ticket(withId: ticketID) {
            information(ticket)
        } else {
            Text("settings.notFound").foregroundStyle(.secondary)
        }
    }
    private func affichage(
        _ titre: LocalizedStringKey,
        icone: String,
        valeur: Text
    ) -> some View {
        HStack {
            Label(titre, systemImage: icone)
            Spacer()
            valeur
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
    private func information(_ ticket: Ticket) -> some View {
        List {
            Section {
                Text(ticket.titre).font(.title2).bold()
            }
            Section("settings.description") {
                if ticket.description.isEmpty {
                    Text("settings.noDescription")
                } else {
                    Text(ticket.description)
                }
            }
            Section("settings.infoSupp") {
                affichage(
                    "settings.categorie",
                    icone: ticket.categorie.icone,
                    valeur: Text(ticket.categorie.libelle)
                )
                affichage(
                    "settings.priorite",
                    icone: "exclamationmark.triangle",
                    valeur: Text(ticket.priorite.libelle)
                )
                affichage(
                    "settings.statut",
                    icone: "checkmark.circle.fill",
                    valeur: Text(ticket.statut.libelle)
                )
                affichage(
                    "settings.createdAt",
                    icone: "calendar",
                    valeur: Text(
                        ticket.dateCreation,
                        format: .dateTime.day().month(.wide).year().hour()
                            .minute()
                    )
                )
                Button(role: .destructive) {
                    confimSupp = true
                } label: {
                    Label("settings.delete", systemImage: "trash")
                }
            }
        }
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
            FormulaireView(ticket: ticket) {
                ticketModif in ticketsVewModel.modifierTicket(ticketModif)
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
}

#Preview {
    let ticketViewModel = TicketsViewModel()
    let userID = UUID()
    ticketViewModel.reinitialiser(de: userID)
    return NavigationStack {
        InformationTicketView(
            ticketsVewModel: ticketViewModel,
            ticketID: ticketViewModel.demandeUtilisateur(userID)[0].id
        )
    }
}
