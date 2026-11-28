//
//  AccueilView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-16.
//
import SwiftUI

struct AccueilView: View {
    let utilisateur: Utilisateur
    let ticketsViewModel: TicketsViewModel
    @Binding var sectionSelectionnee: Onglet
    @State private var afficherNewTicket = false

    private let rows = [GridItem(.adaptive(minimum: 140), spacing: 14)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    if ticketsViewModel.nbTicketsCritique(de: utilisateur.id) > 0 { alerteCritique }
                    statistiques
                    param
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("settings.home")
            .sheet(isPresented: $afficherNewTicket) {
                FormulaireView {
                    ticket in ticketsViewModel.ajouterTicket(ticket, de: utilisateur.id)
                }
            }
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            VStack(alignment: .leading, spacing: 6) {
                Text("settings.hello \(utilisateur.prenom)")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.8))
                Text("\(ticketsViewModel.nbTotalTickets(de: utilisateur.id))")
                    .font(
                        .system(.largeTitle, design: .rounded, weight: .heavy)
                    )
                Text(
                    ticketsViewModel.nbTotalTickets(de: utilisateur.id) > 1
                        ? "settings.totalTickets.other" : "settings.totalTickets.one"
                )
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
            }
            Spacer(minLength: 0)
            anneauDeResolu
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity)
        .background(backgroundCard)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .indigo.opacity(0.35), radius: 16, y: 8)
    }

    private var backgroundCard: some View {
        ZStack {
            LinearGradient(
                colors: [.purple, .indigo, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle().fill(.white.opacity(0.12))
                .frame(width: 180, height: 180)
                .offset(x: 120, y: -70)
            Circle().fill(.white.opacity(0.12))
                .frame(width: 120, height: 120)
                .offset(x: -130, y: 60)
        }
    }

    private var anneauDeResolu: some View {
        ZStack {
            Circle().stroke(.white.opacity(0.25), lineWidth: 10)
            
            Circle().trim(from: 0, to: ticketsViewModel.resolution(de: utilisateur.id))
                .stroke(.white,
                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            VStack(spacing: 0) {
                Text(
                    ticketsViewModel.resolution(de: utilisateur.id),
                    format: .percent.precision(.fractionLength(0))
                )
                .font(.headline.weight(.bold))
                Text("settings.handled").font(.caption2)
            }
        }
        .frame(width: 86, height: 86)
        .animation(.easeInOut, value: ticketsViewModel.resolution(de: utilisateur.id))
    }

    private var alerteCritique: some View {
        let nb = ticketsViewModel.nbTicketsCritique(de: utilisateur.id)
        return Button {
            ticketsViewModel.afficherPrioriteCritique()
            sectionSelectionnee = .tickets
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(.red.gradient, in: Circle())
                VStack(alignment: .leading, spacing: 2) {
                    Text("settings.criticalCount \(nb)")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Text("settings.criticalSubtitle")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.tertiary)
            }
            .padding()
            .background(
                Color.red.opacity(0.12),
                in: RoundedRectangle(cornerRadius: 18)
            )
        }
        .buttonStyle(.plain)
    }

    private var statistiques: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("settings.byStatus").font(.title3.bold())

            LazyVGrid(columns: rows, spacing: 10) {
                ForEach(StatutTicket.allCases) { statut in
                    StatistiqueView(
                        nombre: ticketsViewModel.nbTickets(statut: statut, de: utilisateur.id),
                        total: ticketsViewModel.nbTotalTickets(de: utilisateur.id),
                        libelle: statut.libellePluriel,
                        icone: icone(pour: statut),
                        couleur: couleur(pour: statut)
                    )
                }
            }
        }
    }

    private func icone(pour statut: StatutTicket) -> String {
        switch statut {
        case .nouveau: return "sparkles"
        case .enCours: return "hammer.fill"
        case .resolu: return "checkmark.circle.fill"
        case .ferme: return "lock.fill"
        }
    }

    private func couleur(pour statut: StatutTicket) -> Color {
        switch statut {
        case .nouveau: return .blue
        case .enCours: return .orange
        case .resolu: return .green
        case .ferme: return .gray
        }
    }
    private var param: some View {
        VStack(alignment: .leading, spacing: 12){
            Text("settings.quickAccess").font(.title3.bold())
            HStack(spacing: 14) {
                tuileAction(titre: "settings.newTicket", icone: "plus", couleur: .blue){
                    afficherNewTicket = true
                }
                tuileAction(titre: "settings.allTickets", icone: "list.bullet", couleur: .blue){
                    sectionSelectionnee = .tickets
                }
            }
        }
    }

    private func tuileAction(
        titre: LocalizedStringKey,
        icone: String,
        couleur: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: icone)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        couleur.gradient,
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                Text(titre).font(.headline).foregroundStyle(.primary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                Color(.secondarySystemGroupedBackground),
                in: RoundedRectangle(cornerRadius: 18)
            )
            .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    AccueilView(
        utilisateur: Utilisateur(prenom: "Hind", nom: "Manouzi", courriel: "test@gmail.com", motDePasse: "1234s"),
        ticketsViewModel: TicketsViewModel(),
        sectionSelectionnee: .constant(.accueil)
    )
}
