//
//  ContentView.swift
//  BookShelf
//
//  Created by Vishnuvardhan Reddy on 21/07/2026.
//

import SwiftUI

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

struct Book: Identifiable {
    let id = UUID()
    var title: String
    var author: String
    var genre: Genre
}

struct ContentView: View {
    
    @State private var books: [Book] = []
    @State private var isSheetPresented: Bool = false
    
    var body: some View {
        NavigationStack{
            Group {
                if books.isEmpty {
                    ContentUnavailableView(
                        "No books in your library yet!",
                        systemImage: "book.closed.fill",
                        description: Text("Add a book to get started")
                    )
                } else {
                    List(books) { book in
                        NavigationLink(destination: BookDetailView(book: book)) {
                            BookRow(book: book)
                        }
                    }
                }
            }
            .navigationTitle("My Books")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: presentSheet) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(Color.blue)
                            .padding(8)
                    }
                    .contentShape(Circle())
                }
            }
            #endif // os(iOS)
            .sheet(isPresented: $isSheetPresented) {
                AddBookView{ newBook in
                     books.append(newBook)
                }
            }
        }
    }
    private func presentSheet() {
        isSheetPresented = true
    }
}

struct AddBookView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var bookTitle: String = ""
    @State private var bookAuthor: String = ""
    @State private var bookGenre: Genre = .fantasy
    
    let onAdd: (Book) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Text("Add a new book to the library")
                    .font(.title3)
                    .fontWeight(.bold)
                
                TextField(
                    "Book Title (e.g. Julius Caesar)",
                    text: $bookTitle
                )
                TextField(
                    "Author Name (e.g. William Shakespeare)",
                    text: $bookAuthor
                )
                Picker("Genre", selection: $bookGenre) {
                    ForEach(Genre.allCases) { genre in
                        Text(genre.displayName)
                            .tag(genre)
                    }
                }.pickerStyle(.automatic)
            }
            .navigationTitle(Text("Add Book"))
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newBook = Book(
                            title: bookTitle.trimmingCharacters(in: .whitespacesAndNewlines),
                            author: bookAuthor.trimmingCharacters(in: .whitespacesAndNewlines),
                            genre: bookGenre)
                        onAdd(newBook)
                        dismiss()
                    }
                    .disabled(bookTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || bookAuthor.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

struct BookDetailView: View {
    
    let book: Book
    
    var body: some View {
        VStack {
            Text(book.title)
                .font(Font.body.weight(.semibold))
                .lineLimit(1)
            Text(book.author)
                .font(Font.body.weight(.semibold))
                .lineLimit(1)
                .foregroundColor(.secondary)
            Text(book.genre.displayName)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

struct BookRow: View {
    let book: Book
    
    var body: some View {
        Text("\(book.title) by \(book.author)")
    }
}

#Preview {
    ContentView()
}
