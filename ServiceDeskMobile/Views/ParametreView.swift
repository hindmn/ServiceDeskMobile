//
//  ParametreView.swift
//  ServiceDeskMobile
//
//  Created by Hind Manouzi (Étudiant) on 2026-10-16.
//
import SwiftUI

struct ParametreView: View {
    let ticketsViewModel: TicketsViewModel
    @State private var confirmation = false
    @AppStorage(Cle.modeSombre) private var modeSombre = false
    @AppStorage(Cle.langue) private var langue: Langue = .francais

    var body: some View {
        NavigationStack {
            Form {
                Section("settings.appearance") {
                    Toggle(isOn: $modeSombre) {
                        Label("settings.darkMode", systemImage: "moon.fill")
                    }.tint(.purple)
                }
                Section("settings.language") {
                    Picker(selection: $langue){
                        ForEach(Langue.allCases) {
                            choix in Text(choix.libelle).tag(choix)
                        }
                    } label:{
                        Label("settings.language", systemImage: "globe")
                    }
                }
                Section("settings.data"){
                    Button(role: .destructive) {
                        confirmation = true
                    } label: {
                        Label("settings.reset", systemImage: "arrow.counterClockWise")
                    }
                }
            }
            .navigationTitle("settings.title")
            .confirmationDialog(
                "settings.reset.confirmTitle",
                isPresented: $confirmation,
                titleVisibility: .visible
            ) {
                Button("settings.reset.button", role: .destructive) {
                    ticketsViewModel.reinitialiser()
                }
                Button("button.cancel", role: .cancel) {}
            } message: {
                Text("settings.reset.confirmMessage")
            }
        }
    }
}

#Preview {
    ParametreView(
        ticketsViewModel: TicketsViewModel()
    )
}
