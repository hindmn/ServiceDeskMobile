//
//  DonneesDemo.swift
//  ServiceDeskMobile
//
//  Créé par Khalil Loghlam.
//  420-249-AH — Projet 1
//

import SwiftUI

/// Données de démonstration : 12 tickets couvrant tous les statuts,
/// toutes les priorités et toutes les catégories.
///
/// Répartition : 3 nouveaux, 4 en cours, 3 résolus, 2 fermés.
enum DonneesDemo {
    static func tickets(proprietaire: UUID) -> [Ticket] {
        [ticket(proprietaire, "Problème Wi-Fi au 3e étage", "Le réseau sans fil se déconnecte toutes les 10 minutes dans la salle de réunion.", .reseau, .haute, .enCours, joursPasses: 2,
                batiment: "Pavillon A", local: "A-312", latitude: 45.5017, longitude: -73.5673),
         ticket(proprietaire, "Installation de Microsoft Teams", "Besoin de Teams sur le portable pour les rencontres à distance.", .logiciel, .basse, .resolu, joursPasses: 9,
                batiment: "Pavillon B", local: "B-110", latitude: 45.5088, longitude: -73.5878),
         ticket(proprietaire, "Impossible d'imprimer en couleur", "L'imprimante du 2e étage n'imprime qu'en noir et blanc.", .imprimante, .moyenne, .ferme, joursPasses: 15,
                batiment: "Pavillon B", local: "B-214"),
         ticket(proprietaire, "Mot de passe expiré", "Le mot de passe a expiré et la session ne peut plus être ouverte.",
                .compteUtilisateur, .haute, .resolu, joursPasses: 6,
                batiment: "Pavillon C", local: "C-201", latitude: 45.4972, longitude: -73.5790),
         ticket(proprietaire, "Serveur de fichiers inaccessible", "Le dossier partagé de la comptabilité ne répond plus.",
                .reseau, .critique, .nouveau, joursPasses: 0.2,
                batiment: "Pavillon A", local: "Salle des serveurs", latitude: 45.5155, longitude: -73.5610),
         ticket(proprietaire, "Demande de formation sur Excel", "L'équipe de comptabilité souhaite une formation sur les tableaux croisés dynamiques.",
                .autre, .basse, .enCours, joursPasses: 4,
                batiment: "Pavillon C", local: "C-305"),
         ticket(proprietaire, "VPN qui se déconnecte", "Le VPN se coupe après quelques minutes en télétravail.",
                .reseau, .haute, .nouveau, joursPasses: 1,
                batiment: "Télétravail", local: "Domicile", latitude: 45.5230, longitude: -73.5980),
         ticket(proprietaire, "Licence Adobe expirée", "Acrobat indique que la licence est expirée.",
                .logiciel, .moyenne, .enCours, joursPasses: 5,
                batiment: "Pavillon B", local: "B-402", latitude: 45.4950, longitude: -73.5620),
         ticket(proprietaire, "Clavier défectueux", "Plusieurs touches du clavier ne répondent plus.",
                .materiel, .basse, .resolu, joursPasses: 12,
                batiment: "Pavillon A", local: "A-108"),
         ticket(proprietaire, "Accès refusé au dossier partagé", "Message « accès refusé » sur le dossier des ressources humaines.",
                .compteUtilisateur, .haute, .enCours, joursPasses: 3,
                batiment: "Pavillon D", local: "D-150", latitude: 45.5310, longitude: -73.6120),
         ticket(proprietaire, "Bourrage papier récurrent", "L'imprimante du rez-de-chaussée se bloque à chaque impression recto verso.",
                .imprimante, .basse, .ferme, joursPasses: 20,
                batiment: "Pavillon A", local: "Rez-de-chaussée"),
         ticket(proprietaire, "Application de paie qui plante", "L'application se ferme au moment de générer les talons de paie.",
                .logiciel, .critique, .nouveau, joursPasses: 0.5,
                batiment: "Pavillon D", local: "D-220", latitude: 45.5060, longitude: -73.5540)
        ]
    }

    private static func ticket(
        _ proprietaire: UUID,
        _ titre: String,
        _ description: String,
        _ categorie: CategorieTicket,
        _ priorite: PrioriteTicket,
        _ statut: StatutTicket,
        joursPasses: Double,
        batiment: String,
        local: String,
        latitude: Double? = nil,
        longitude: Double? = nil
    ) -> Ticket {
        Ticket(
            proprietaireID: proprietaire,
            titre: titre,
            description: description,
            categorie: categorie,
            priorite: priorite,
            statut: statut,
            dateCreation: Date(timeIntervalSinceNow: -joursPasses * 86_400),
            latitude: latitude,
            longtitude: longitude,
            batiment: batiment,
            local: local
        )
    }
}
