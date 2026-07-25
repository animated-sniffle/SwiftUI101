//
//  SettingsView.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import SwiftUI

enum UnitSystem: String, CaseIterable, Identifiable {
    case metric = "Metric"
    case imperial = "Imperial"

    var id: Self { self }
}

enum AppAppearance: String, CaseIterable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"

    var id: Self { self }
}

struct SettingsView: View {
    @State private var unitSystem: UnitSystem = .metric
    @State private var appAppearance: AppAppearance = .system

    var body: some View {
        NavigationStack {
            Form {
                Section("Units") {
                    Picker("Preferred Units", selection: $unitSystem) {
                        ForEach(UnitSystem.allCases) { unit in
                            Text(unit.rawValue)
                                .tag(unit)
                        }
                    }
                }

                Section("Appearance") {
                    Picker("App Theme", selection: $appAppearance) {
                        ForEach(AppAppearance.allCases) { appearance in
                            Text(appearance.rawValue)
                                .tag(appearance)
                        }
                    }
                }

                Section("Current Preferences") {
                    LabeledContent("Units", value: unitSystem.rawValue)
                    LabeledContent("Appearance",value: appAppearance.rawValue)
                }

            }
            .navigationTitle("Settings")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }
}

#Preview {
    SettingsView()
}
