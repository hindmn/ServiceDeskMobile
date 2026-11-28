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

    /// Mode courant. @State : il n'a pas à être conservé entre deux lancements (8.1).
    @State private var mode: ModeAffichage = .liste

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                choixMode
                barreFiltres

                if mode == .liste {
                    liste
                } else {
                    CarteTicketsView(
                        ticketsVewModel: ticketsVewModel,
                        utilisateurID: utilisateurID
                    )
                }
            }
            .background(Color("FondColor"))
            .navigationTitle("settings.ticket")
            .searchable(
                text: $ticketsVewModel.recherchee,
                prompt: "settings.search"
            )
            .navigationDestination(for: UUID.self) { id in
                InformationTicketView(
                    ticketsVewModel: ticketsVewModel,
                    ticketID: id
                )
            }
        }
    }


    private var choixMode: some View {
        Picker("settings.mode", selection: $mode) {
            ForEach(ModeAffichage.allCases) { choix in
                Text(choix.libelle).tag(choix)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
        .padding(.top, 8)
    }

    private var barreFiltres: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                HStack(spacing: 4) {
                    Image(systemName: "circle.dashed")
                        .foregroundStyle(.secondary)
                    statutFiltre
                }
                .pastilleFiltre()

                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle")
                        .foregroundStyle(.secondary)
                    prioriteFiltre
                }
                .pastilleFiltre()

                HStack(spacing: 4) {
                    Image(systemName: "arrow.up.arrow.down")
                        .foregroundStyle(.secondary)
                    trie
                }
                .pastilleFiltre()
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
    }

    private var statutFiltre: some View {
        Picker("settings.statut", selection: $ticketsVewModel.statutFiltre) {
            Text("settings.tous").tag(StatutTicket?.none)
            ForEach(StatutTicket.allCases) { statut in
                Text(statut.libelle).tag(StatutTicket?.some(statut))
            }
        }
    }

    private var prioriteFiltre: some View {
        Picker(
            "settings.priorite",
            selection: $ticketsVewModel.prioriteFiltre
        ) {
            Text("settings.tous").tag(PrioriteTicket?.none)
            ForEach(PrioriteTicket.allCases) { priorite in
                Text(priorite.libelle).tag(PrioriteTicket?.some(priorite))
            }
        }
    }

    private var trie: some View {
        Picker("settings.trier", selection: $ticketsVewModel.ordreTri) {
            ForEach(OrdreTri.allCases) { ordre in
                Text(ordre.titre).tag(ordre)
            }
        }
    }

    private var liste: some View {
        ScrollView {
            ScrollView {
                LazyVStack(spacing: 12) {
                    if ticketsVewModel
                        .afficherTickets(de: utilisateurID).isEmpty {
                        message.styleCarte()
                    } else {
                        ForEach(
                            ticketsVewModel.afficherTickets(de: utilisateurID)
                        ) { ticket in
                            NavigationLink(value: ticket.id) {
                                TicketsRowView(ticket: ticket)
                                    .styleCarte()
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
            }
        }
    }

    private var message: some View {
        VStack(spacing: 8) {
            Image(systemName: "tray")
                .font(.title)
                .foregroundStyle(.secondary)
            Text(ticketsVewModel.demandeUtilisateur(utilisateurID).isEmpty
                 ? "settings.empty" : "settings.noResult")
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 15)
    }
}


private extension View {
    func pastilleFiltre() -> some View {
        self
            .padding(.leading, 12)
            .background(Color("CarteColor"), in: Capsule())
    }
}

#Preview {
    TicketView(ticketsVewModel: TicketsViewModel(), utilisateurID: UUID())
}
