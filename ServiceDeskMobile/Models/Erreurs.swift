//
//  Erreurs.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-27.
//
import SwiftUI

enum Erreurs {
    case champsVides
    case courrielInvalide
    case mdpDifferents
    case courrielUtilises
    case idsInvalides
    case mdpIncorrect

    var message: LocalizedStringKey {
        switch self {
        case .champsVides:
            return "settings.error.emptyFields"
        case .courrielInvalide:
            return "settings.error.invalidEmail"
        case .mdpDifferents:
            return "settings.error.passwordMismatch"
        case .courrielUtilises:
            return "settings.error.emailTaken"
        case .idsInvalides:
            return "settings.error.invalidCredentials"
        case .mdpIncorrect:
            return "settings.error.wrongCurrentPassword"
        }
    }
}
