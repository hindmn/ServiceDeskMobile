//
//  TicketView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-16.
//
import SwiftUI

struct TicketView: View {
    @Bindable var ticketsVewModel: TicketsViewModel
    let utilisateurID: UUID
    var body: some View {
        NavigationStack {
            List {
                Section {
                    statutFiltre
                    prioriteFiltre
                    trie
                }
                Section("settings.ticketsSection") {
                    if ticketsVewModel.afficherTickets(de: utilisateurID).isEmpty {
                        message
                    } else {
                        ForEach(ticketsVewModel.afficherTickets(de: utilisateurID)) { ticket in
                            NavigationLink(value: ticket.id) {
                                TicketsRowView(ticket: ticket)
                            }
                        }
                    }
                }
            }
            .navigationTitle("settings.ticket")
            .searchable(text: $ticketsVewModel.recherchee, prompt: "settings.search")
            .navigationDestination(for: UUID.self) {
                id in
                InformationTicketView(
                    ticketsVewModel: ticketsVewModel,
                    ticketID: id
                )
            }
        }
    }
    private var message: some View {
        VStack(spacing: 8) {
            Image(systemName: "tray").font(.title)
                .foregroundStyle(.secondary)
            Text(
                ticketsVewModel.demandeUtilisateur(utilisateurID).isEmpty
                    ? "settings.empty" : "settings.noResult"
            )
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 15)
    }
    private var statutFiltre: some View {
        Picker("settings.statut", selection: $ticketsVewModel.statutFiltre) {
            Text("settings.tous").tag(StatutTicket?.none)
            ForEach(StatutTicket.allCases) { statut in
                Text(statut.libelle).tag(StatutTicket?.some(statut))
            }
        }.pickerStyle(.automatic)
    }
    private var trie: some View {
        Picker("settings.trier", selection: $ticketsVewModel.ordreTri) {
            ForEach(OrdreTri.allCases) { ordre in Text(ordre.titre).tag(ordre)
            }
        }
    }
    private var prioriteFiltre: some View {
        Picker("settings.priorite", selection: $ticketsVewModel.prioriteFiltre) {
            Text("settings.tous").tag(PrioriteTicket?.none)
            ForEach(PrioriteTicket.allCases) { priorite in
                Text(priorite.libelle).tag(PrioriteTicket?.some(priorite))
            }
        }
    }
}

#Preview {
    TicketView(ticketsVewModel: TicketsViewModel(), utilisateurID: UUID())
}
