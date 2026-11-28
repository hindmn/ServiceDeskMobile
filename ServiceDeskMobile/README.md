# ServiceDeskMobile V2
Projet 1 : 420-249-AH Programmation mobile iOS
Fait par : Hind Manouzi

 
## Organisation du projet (MVVM)
- `Models` : les données manipulées (Utilisateur, Ticket, CategorieTicket, PrioriteTicket, StatutTicket, OrdreTri, ModeAffichage, Langue, Erreurs) et les clés @AppStorage (Cle). Validation.swift contient les règles d'une demande valide (titre obligatoire et une localisation : coordonnées ou emplacement descriptif).
- `Services` : les seuls fichiers qui lisent et écrivent les fichiers JSON (JSONStore) ou qui utilisent Core Location (Localisation). DonneesDemo contient le jeu de démonstration.
- `ViewModels` : TicketsViewModel (demandes de l'utilisateur connecté, recherche, filtres, tri, statistiques) et UtilisateursViewModel (comptes, connexion, inscription, profil, mot de passe).
- `Views` : l'affichage, la saisie et la navigation seulement. Aucune vue ne lit ou n'écrit de fichier.

## Fichiers de persistance
- `utilisateurs.json` : les comptes (prénom, nom, courriel, mot de passe), lu et écrit par UtilisateursViewModel avec JSONStore.
- `tickets.json` : les demandes de tous les utilisateurs. Chaque demande a un `proprietaireID`, ce qui permet d'afficher seulement les demandes de l'utilisateur connecté.

## @AppStorage
- `modeSombre` : le mode d'apparence (remplace le fichier preferences.json du Projet 1).
- `langue` : la langue choisie (`fr-CA` ou `en`).
- `utilisateurConnecteID` : l'identifiant de l'utilisateur connecté (session). Il est vidé seulement à la déconnexion. Aucun mot de passe n'est enregistré dans @AppStorage.
La langue et le mode sombre sont des préférences globales : elles restent les mêmes quand un autre utilisateur se connecte.
 

## String Catalog
Tous les textes de l'interface sont dans `Localizable.xcstrings`, en English (`en`) et en Français (`fr-CA`). Les clés commencent par `settings.`. Les libellés des catégories, priorités et statuts sont des `LocalizedStringKey`. La langue est appliquée à toute l'application avec `.environment(\.locale, ...)` dans ServiceDeskMobileApp, sans redémarrage.
 
## Fonctionnalités ajoutées dans la V2
- Inscription (avec validation), connexion, déconnexion et session conservée au redémarrage.
- Demandes séparées par utilisateur ; un nouveau compte démarre sans demande ; la réinitialisation ne touche que les demandes de l'utilisateur connecté.
- Profil (prénom et nom modifiables, courriel en lecture seule) et changement du mot de passe dans une feuille (.sheet).
- Localisation d'une demande : position actuelle avec Core Location, ou emplacement descriptif (bâtiment, local) obligatoire si la position est refusée ou indisponible.
- Section Demandes en mode Liste ou Carte (Picker segmenté). La carte affiche un marqueur par demande avec des coordonnées ; la recherche, les filtres et le tri s'appliquent aux deux modes.
- Interaction tactile : sur la carte, on peut glisser la fiche de la demande sélectionnée vers le bas pour la fermer (DragGesture, @GestureState). Utile pour revenir rapidement à la carte.
- Application en Français et en English, et nouveau style visuel avec des couleurs dans Assets (variantes clair et sombre).

## Choix techniques hors des notes de cours
- `Map(selection:)` avec `.tag(ticket.id)` sur les marqueurs : nécessaire pour savoir quel marqueur est sélectionné et afficher sa fiche.
- `.id(langue)` dans ServiceDeskMobileApp : force la mise à jour des titres de navigation quand on change de langue.


## Fonctionnalités non réalisées
Aucune.
 
