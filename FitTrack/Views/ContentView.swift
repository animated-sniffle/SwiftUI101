//
//  ContentView.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var workouts: [Workout] = []
    
    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "rectangle.3.group") {
                DashboardView(workouts: workouts)
            }
            Tab("Workouts", systemImage: "figure.run.square.stack") {
                WorkoutsView(workouts: $workouts)
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
        }.tabViewStyle(.sidebarAdaptable)
    }
}

#Preview {
    ContentView()
}
