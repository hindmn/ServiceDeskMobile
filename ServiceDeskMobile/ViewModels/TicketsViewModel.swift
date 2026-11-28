//
//  TicketsViewModel.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-16.
//
import SwiftUI
import Observation

@Observable
final class TicketsViewModel {
    private(set) var tickets: [Ticket] = []
    private let store = JSONStore(nomFichier: "tickets.json")

    func nbTotalTickets(de utilisateurID: UUID) -> Int {
        demandeUtilisateur(utilisateurID).count
    }

    init() {
        tickets = store.charger([Ticket].self) ?? []
    }
    
    private func enregistrer() {
        store.sauvegarder(tickets)
    }
    func nbTickets(statut: StatutTicket, de utilisateurID: UUID) -> Int {
        demandeUtilisateur(utilisateurID).filter { $0.statut == statut }.count
    }

    var recherchee = ""
    var statutFiltre: StatutTicket? = nil
    var prioriteFiltre: PrioriteTicket? = nil
    var ordreTri: OrdreTri = .plusRecent
    
    func afficherTickets(de utilisateurID: UUID) -> [Ticket] {
        let results = demandeUtilisateur(utilisateurID).filter { ticket in
            rechercheTrouvee(ticket) && filtrer(ticket)
        }
        return trie(results)
    }

    func ticketsCarte(de utilisateurID: UUID) -> [Ticket] {
        afficherTickets(de: utilisateurID).filter {$0.coordonneesExist}
    }
    
    private func rechercheTrouvee(_ ticket: Ticket) -> Bool {
        let texte = recherchee.trimmingCharacters(in: .whitespaces)
        guard !texte.isEmpty else { return true }
        return ticket.titre.localizedCaseInsensitiveContains(texte)
            || ticket.description.localizedCaseInsensitiveContains(texte)
    }
    private func filtrer(_ ticket: Ticket) -> Bool {
        let statutFiltre = statutFiltre == nil || ticket.statut == statutFiltre
        let prioriteFiltre = prioriteFiltre == nil || ticket.priorite == prioriteFiltre
        return statutFiltre && prioriteFiltre
    }
    func afficherPrioriteCritique(){
        recherchee = ""
        statutFiltre = nil
        prioriteFiltre = .critique
    }
    private func trie(_ listeTicket: [Ticket]) -> [Ticket] {
        switch ordreTri {
        case .plusRecent:
            return listeTicket.sorted { $0.dateCreation > $1.dateCreation }
        case .plusAncien:
            return listeTicket.sorted { $0.dateCreation < $1.dateCreation }
        case .croissant: return listeTicket.sorted { $0.priorite < $1.priorite }
        case .decroissant:
            return listeTicket.sorted { $0.priorite > $1.priorite }
        }
    }
    func ticket(withId id: UUID) -> Ticket? {
        tickets.first { $0.id == id }
    }
    func demandeUtilisateur(_ utilisateurID: UUID) -> [Ticket] {
        tickets.filter{$0.proprietaireID == utilisateurID}
    }
    func ajouterTicket(_ ticket: Ticket, de utilisateurID: UUID) {
        guard ticket.ticketValide else { return }
        let nouveauTicket = Ticket(
            proprietaireID: utilisateurID,
            titre: ticket.titre,
            description: ticket.description,
            categorie: ticket.categorie,
            priorite: ticket.priorite,
            latitude: ticket.latitude,
            longtitude: ticket.longitude,
            batiment: ticket.batiment,
            local: ticket.local
        )
        tickets.append(nouveauTicket)
        enregistrer()
    }

    func modifierTicket(_ ticket: Ticket) {
        guard ticket.ticketValide,
            let index = tickets.firstIndex(where: { $0.id == ticket.id })
        else { return }
        tickets[index] = ticket
        enregistrer()
    }
    func supprimer(id: UUID) {
        tickets.removeAll { $0.id == id }
        enregistrer()
    }
    func reinitialiser(de utilisateurID: UUID) {
        tickets.removeAll{$0.proprietaireID == utilisateurID}
        tickets.append(contentsOf: DonneesDemo.tickets(proprietaire: utilisateurID))
        enregistrer()
    }
    func resolution(de utilisateurID: UUID) -> Double{
        let total = nbTotalTickets(de: utilisateurID)
        guard total > 0 else{ return 0}
        let ticketTraite = nbTickets(statut: .resolu, de: utilisateurID) + nbTickets(statut: .ferme, de: utilisateurID)
        return Double(ticketTraite) / Double(total)
    }
    func nbTicketsCritique(de utilisateurID: UUID) -> Int{
        demandeUtilisateur(utilisateurID).filter{ $0.priorite == .critique}.count
    }
}
