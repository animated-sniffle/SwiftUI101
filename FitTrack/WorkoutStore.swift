//
//  WorkoutStore.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 25/07/2026.
//

import Foundation

enum WorkoutPersistenceError: Error {
    case documentsDirectoryUnavailable
}

struct WorkoutPersistence {
    private var fileURL: URL {
        get throws {
            guard let documentsDirectory = FileManager.default.urls(
                for: .documentDirectory,
                in: .userDomainMask
            ).first else {
                throw WorkoutPersistenceError.documentsDirectoryUnavailable
            }

            return documentsDirectory
                .appendingPathComponent("workouts")
                .appendingPathExtension("json")
        }
    }

    func load() throws -> [Workout] {
        let url = try fileURL

        guard FileManager.default.fileExists(atPath: url.path) else {
            return []
        }

        let data = try Data(contentsOf: url)

        return try JSONDecoder().decode(
            [Workout].self,
            from: data
        )
    }

    func save(_ workouts: [Workout]) throws {
        let data = try JSONEncoder().encode(workouts)

        try data.write(
            to: fileURL,
            options: [.atomic, .completeFileProtection]
        )
    }
}

struct WorkoutStore {
    private let persistence: WorkoutPersistence

    var workouts: [Workout] = []

    init(persistence: WorkoutPersistence = WorkoutPersistence()) {
        self.persistence = persistence
    }

    mutating func load() throws {
        workouts = try persistence.load()
    }

    func save() throws {
        try persistence.save(workouts)
    }

    mutating func addWorkout(_ workout: Workout) throws {
        workouts.append(workout)
        try save()
    }

    mutating func deleteWorkout(_ workout: Workout) throws {
        workouts.removeAll { $0.id == workout.id }
        try save()
    }

    mutating func updateWorkout(_ updatedWorkout: Workout) throws {
        guard let index = workouts.firstIndex(
            where: { $0.id == updatedWorkout.id }
        ) else {
            return
        }

        workouts[index] = updatedWorkout
        try save()
    }
}
