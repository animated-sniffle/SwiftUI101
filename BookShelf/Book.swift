//
//  Book.swift
//  BookShelf
//
//  Created by Vishnuvardhan Reddy on 23/07/2026.
//

import Foundation

struct Book: Identifiable, Equatable {
    let id: UUID
    var title: String
    var author: String
    var genre: Genre
}
