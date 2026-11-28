//
//  FormulaireView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-17.
//
import SwiftUI
internal import _LocationEssentials

struct FormulaireView: View {
    @Environment(\.dismiss) private var dismiss
    private let ticket: Ticket?
    private let save: (Ticket) -> Void
    @State private var titre: String
    @State private var description: String
    @State private var categorie: CategorieTicket
    @State private var statut: StatutTicket
    @State private var priorite: PrioriteTicket
    @State private var batiment: String
    @State private var local: String
    @State private var localisation = Localisation()
    @State private var utiliserPosition = false

    init(ticket: Ticket? = nil, save: @escaping (Ticket) -> Void) {
        self.ticket = ticket
        self.save = save
        _titre = State(initialValue: ticket?.titre ?? "")
        _description = State(initialValue: ticket?.description ?? "")
        _categorie = State(initialValue: ticket?.categorie ?? .materiel)
        _statut = State(initialValue: ticket?.statut ?? .nouveau)
        _priorite = State(initialValue: ticket?.priorite ?? .basse)
        _batiment = State(initialValue: ticket?.batiment ?? "")
        _local = State(initialValue: ticket?.local ?? "")
    }

    private var latitudeChoisie: Double? {
        if utiliserPosition, let position = localisation.position {
            return position.coordinate.latitude
        }
        return ticket?.latitude
    }

    private var longitudeChoisie: Double? {
        if utiliserPosition, let position = localisation.position {
            return position.coordinate.longitude
        }
        return ticket?.longtitude
    }

    private var ticketEntree: Ticket {
        var resultat =
            ticket
            ?? Ticket(
                proprietaireID: UUID(),
                titre: "",
                description: "",
                categorie: .logiciel,
                priorite: .basse
            )
        resultat.titre = titre
        resultat.description = description
        resultat.statut = statut
        resultat.categorie = categorie
        resultat.priorite = priorite
        resultat.latitude = latitudeChoisie
        resultat.longtitude = longitudeChoisie
        resultat.batiment = batiment
        resultat.local = local
        return resultat
    }

    var body: some View {
        NavigationStack {
            Form {
                sectionDemande
                sectionClassification
                sectionLocalisation
            }
            .navigationTitle(
                ticket == nil ? "settings.ajouter" : "settings.modifier"
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("button.cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("button.save") {
                        save(ticketEntree)
                        dismiss()
                    }
                    .disabled(!ticketEntree.ticketValide)
                }
            }
        }
    }

    private var sectionDemande: some View {
        Section("settings.demande") {
            TextField("settings.titre", text: $titre).font(.headline)
            TextEditor(text: $description).frame(minHeight: 90)
        }
    }

    private var sectionClassification: some View {
        Section("settings.classification") {
            Picker(selection: $categorie) {
                ForEach(CategorieTicket.allCases) {
                    categorie in
                    Label(categorie.libelle, systemImage: categorie.icone).tag(
                        categorie
                    )
                }
            } label: {
                Label("settings.categorie", systemImage: "square.grid.2x2")
            }

            Picker(selection: $priorite) {
                ForEach(PrioriteTicket.allCases) {
                    priorite in Text(priorite.libelle).tag(priorite)
                }
            } label: {
                Label(
                    "settings.priorite",
                    systemImage: "exclamationmark.triangle"
                )
            }

            if ticket != nil {
                Picker(selection: $statut) {
                    ForEach(StatutTicket.allCases) {
                        statut in Text(statut.libelle).tag(statut)
                    }
                } label: {
                    Label("settings.statut", systemImage: "circle.dashed")
                }
            }
        }
    }

    private var sectionLocalisation: some View {
        Section {
            TextField("settings.location.building", text: $batiment)
            TextField("settings.location.room", text: $local)

            positionActuelle

            if let message = localisation.messageErreur {
                Label(message, systemImage: "exclamationmark.circle")
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            if localisation.statut == .denied {
                Button("settings.location.openSettings") {
                    if let url = URL(
                        string: UIApplication.openSettingsURLString
                    ) {
                        UIApplication.shared.open(url)
                    }
                }
            }

            Button {
                utiliserPosition = true
                localisation.demandePosition()
            } label: {
                Label(
                    "settings.location.useCurrent",
                    systemImage: "location.fill"
                ).frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        } header: {
            Text("settings.location")
        } footer: {
            Text("settings.location.footer")
        }
    }

    private var positionActuelle: some View {
        HStack(spacing: 12) {
            Image(
                systemName: latitudeChoisie == nil
                    ? "location.slash" : "checkmark.circle.fill"
            )
            .font(.title3)
            .foregroundStyle(
                latitudeChoisie == nil ? Color.secondary : Color.green
            )

            VStack(alignment: .leading, spacing: 2) {
                Text("settings.location.current")
                    .font(.subheadline.weight(.semibold))
                if let latitude = latitudeChoisie,
                    let longitude = longitudeChoisie
                {
                    Text(
                        "settings.location.coords \(String(format: "%.4f", latitude)) \(String(format: "%.4f", longitude))"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                } else {
                    Text("settings.location.unavailable")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
