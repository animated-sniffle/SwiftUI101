//
//  ContentView.swift
//  BookShelf
//
//  Created by Vishnuvardhan Reddy on 21/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var books: [Book] = []
    @State private var showAddBookSheet: Bool = false
    
    @State private var bookToEdit: Book?
    
    var body: some View {
        NavigationStack {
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
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive, action: {
                                deleteBook(book)
                            }) {
                                Image(systemName: "trash")
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button(action: {
                                bookToEdit = book
                            }) {
                                Image(systemName: "square.and.pencil")
                            }.tint(.blue)
                        }
                    }
                }
            }
            .navigationTitle("My Books")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                // Semantic placement handles both platforms automatically
                ToolbarItem(placement: .primaryAction) {
                    Button(action: presentAddBookSheet) {
                        Label("Add Book", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddBookSheet) {
                AddBookView { newBook in
                     books.append(newBook)
                }
            }
            .sheet(item: $bookToEdit) { book in
                EditBookView(book: book) { editedBook in
                    editBook(editedBook)
                }
            }
        }
    }
    
    private func presentAddBookSheet() {
        showAddBookSheet = true
    }
    
    
    private func editBook(_ book: Book) {
        if let index = books.firstIndex(where: { $0.id == book.id}) {
            books[index] = book
        }
    }
    
    private func deleteBook(_ book: Book) {
        books.removeAll(where: { $0.id == book.id })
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
            Text("Enter the book details")
                .font(.title3)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
            Form {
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
            .padding(4)
            .scrollContentBackground(.hidden)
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
                            id: UUID(),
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

struct EditBookView: View {
    @Environment(\.dismiss) var dismiss
    
    let book: Book
    let onSave: (Book) -> Void
    
    @State private var bookTitle: String = ""
    @State private var bookAuthor: String = ""
    @State private var bookGenre: Genre = .fantasy
    
    init(book: Book, onSave: @escaping (Book) -> Void) {
        self.book = book
        self.onSave = onSave
        
        _bookTitle = State(initialValue: book.title)
        _bookAuthor = State(initialValue: book.author)
        _bookGenre = State(initialValue: book.genre)
    }
    
    var body: some View {
        NavigationStack {
            Text("Edit details")
                .font(.title3)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
            Form {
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
            .padding(4)
            .scrollContentBackground(.hidden)
            .navigationTitle(Text("Edit Book"))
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
                        let updatedBook = Book(
                            id: book.id,
                            title: bookTitle.trimmingCharacters(in: .whitespacesAndNewlines),
                            author: bookAuthor.trimmingCharacters(in: .whitespacesAndNewlines),
                            genre: bookGenre)
                        onSave(updatedBook)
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
