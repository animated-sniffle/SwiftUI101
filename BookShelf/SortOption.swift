//
//  SortOption.swift
//  BookShelf
//
//  Created by Vishnuvardhan Reddy on 23/07/2026.
//

import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case titleAscending = "Title (A-Z)"
    case titleDescending = "Title (Z-A)"
    case authorAscending = "Author (A-Z)"
    case authorDescending = "Author (Z-A)"
    case genre = "Genre"
    
    var id: Self { self }
}
