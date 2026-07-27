//
//  Workout.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import Foundation

struct Workout: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var durationInMinutes: Int
    var createdDate: Date
}


enum SortOptions: String, CaseIterable, Identifiable {
    case titleAscending = "Title (A-Z)"
    case titleDescending = "Title (Z-A)"
    case workoutMinutesAscending = "Duration (Low to High)"
    case workoutMinutesDescending = "Duration (High to Low)"
    
    var id: Self { self }
}
