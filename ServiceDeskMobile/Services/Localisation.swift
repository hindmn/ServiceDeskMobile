//
//  Localisation.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-11-26.
//
import CoreLocation
import Observation
import SwiftUI

@Observable
class Localisation: NSObject {
    private let manager = CLLocationManager()
    var position: CLLocation?
    var statut: CLAuthorizationStatus = .notDetermined
    var messageErreur: LocalizedStringKey?
    
    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        statut = manager.authorizationStatus
    }
    
    func demandePosition() {
        switch manager.authorizationStatus {
        case.notDetermined: manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways: manager.requestLocation()
        case .denied, .restricted: messageErreur = "settings.location.denied"
        @unknown default:
            break
        }
    }
}

extension Localisation: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        statut = manager.authorizationStatus
        if statut == .authorizedWhenInUse || statut == .authorizedAlways {
            manager.requestLocation()
        }
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let derniereLoc = locations.last, derniereLoc.horizontalAccuracy >= 0 else { return }
        position = derniereLoc
        messageErreur = nil
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        messageErreur = "settings.location.failed"
    }
}
