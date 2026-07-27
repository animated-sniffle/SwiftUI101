//
//  ContentView.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var store = WorkoutStore()
    @State private var hasLoadedInitialData: Bool = false
    
    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "rectangle.3.group") {
                DashboardView(workouts: store.workouts)
            }
            Tab("Workouts", systemImage: "figure.run.square.stack") {
                WorkoutsView(workouts: $store.workouts)
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
        }
        .onAppear {
            loadInitialData()
        }
        .onChange(of: store.workouts) {
            guard hasLoadedInitialData else { return }
            saveCurrentData()
        }
        .tabViewStyle(.sidebarAdaptable)
    }
    
    private func loadInitialData() {
        do {
            try store.load()
        } catch {
            print("Failed to parse or load JSON Store contents: \(error.localizedDescription)")
        }
    }
    
    private func saveCurrentData() {
        do {
            try store.save()
            hasLoadedInitialData = true
        } catch {
            print("Failed to commit workout updates to storage hardware: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}
