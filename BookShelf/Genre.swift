//
//  Genre.swift
//  BookShelf
//
//  Created by Vishnuvardhan Reddy on 23/07/2026.
//

import Foundation

enum Genre: String, CaseIterable, Identifiable {
    case fantasy
    case horror
    case romance
    case thriller
    case selfImprovement

    var id: Self { self }

    var displayName: String {
        switch self {
        case .fantasy:
            "Fantasy"
        case .horror:
            "Horror"
        case .romance:
            "Romance"
        case .thriller:
            "Thriller"
        case .selfImprovement:
            "Self Improvement"
        }
    }
}
