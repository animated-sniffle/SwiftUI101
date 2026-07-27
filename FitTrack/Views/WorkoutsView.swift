//
//  WorkoutsView.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import SwiftUI

struct WorkoutsView: View {
    
    @Binding var workouts: [Workout]
    @State private var presentSheet: Bool = false
    
    @State private var searchText: String = ""
    @State private var sortOption = SortOptions.titleAscending
    
    var processedWorkouts: [Workout] {
        let filteredWorkouts = workouts.filter { workout in
            searchText.isEmpty ||
            workout.title.localizedStandardContains(searchText) ||
            workout.durationInMinutes.description.localizedStandardContains(searchText)
        }
        
        switch sortOption {
        case .titleAscending:
            return filteredWorkouts.sorted { $0.title.localizedStandardCompare($1.title) == .orderedAscending }
        case .titleDescending:
            return filteredWorkouts.sorted { $0.title.localizedStandardCompare($1.title) == .orderedDescending }
        case .workoutMinutesAscending:
            return filteredWorkouts.sorted { $0.durationInMinutes < $1.durationInMinutes }
        case .workoutMinutesDescending:
            return filteredWorkouts.sorted { $0.durationInMinutes > $1.durationInMinutes }
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if workouts.isEmpty {
                    ContentUnavailableView(
                        "No Workouts Yet",
                        systemImage: "house.badge.exclamationmark",
                        description: Text("Add some workouts to display here")
                    )
                } else if processedWorkouts.isEmpty{
                    ContentUnavailableView(
                        "No Workouts Found",
                        systemImage: "figure.walk.motion.trianglebadge.exclamationmark",
                        description: Text("Try refining your search")
                    )
                } else {
                    List(processedWorkouts) { workout in
                        NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                            WorkoutRowView(workout: workout)
                        }
                    }
                }
            }
            .navigationTitle(Text("Workouts"))
            .navigationBarTitleDisplayMode(.inline)
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer,
                prompt: "Search Workouts...",
            )
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: {
                        presentSheet.toggle()
                    }) {
                        Image(systemName: "plus")
                    }
                }
                DefaultToolbarItem(kind: .search, placement: .navigation)
                                
                ToolbarItem(placement: .secondaryAction) {
                    Menu {
                        Picker("Sort By", selection: $sortOption) {
                            ForEach(SortOptions.allCases) { option in
                                Text(option.rawValue).tag(option)
                            }
                        }
                    } label: {
                        Label("Sort", systemImage: "arrow.up.arrow.down")
                    }
                }
            }
            .sheet(isPresented: $presentSheet) {
                AddWorkoutView { newWorkout in
                    workouts.append(newWorkout)
                }
            }
        }
    }
}

struct AddWorkoutView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var durationInMinutes: Int = 5
    
    let onAdd: (Workout) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Add New Workout"){
                    TextField(
                        "Workout Name (e.g. Running)",
                        text: $title
                    )
                    Stepper(
                        "\(durationInMinutes.formatted(.number)) Minutes",
                        value: $durationInMinutes,
                        in: 1...60,
                        step: 1
                    )
                }
            }
            .scrollContentBackground(.hidden)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(Color.red)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let newWorkout = Workout(
                            id: UUID(),
                            title: title,
                            durationInMinutes: durationInMinutes,
                            createdDate: Date())
                        onAdd(newWorkout)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .foregroundStyle(Color.accentColor)
                }
            }
        }
    }
}

struct WorkoutDetailView: View {
    let workout: Workout
    
    var body: some View {
        VStack {
            Text("\(workout.title) for \(workout.durationInMinutes) minutes")
        }
    }
}

struct WorkoutRowView: View {
    let workout: Workout
    
    var body: some View {
        HStack {
            Image(systemName: UIImage(systemName: workout.title.lowercased()) != nil ? workout.title.lowercased() : "figure.run")
                            .font(.title)
                            .frame(width: 40)
            VStack(alignment: .leading) {
                Text(workout.title)
                    .font(.title2)
                    .fontWeight(.bold)
                Text("\(workout.durationInMinutes) minutes")
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text("\(workout.createdDate.formatted(date: .abbreviated, time: .omitted))")
        }
    }
}

#Preview {
    @Previewable @State var workouts: [Workout] = [
        Workout(
            id: UUID(),
            title: "Running",
            durationInMinutes: 30,
            createdDate: Date()
        )
    ]

    WorkoutsView(workouts: $workouts)
}
