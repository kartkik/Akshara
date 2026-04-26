//
//  BookModel.swift
//  Akshara
//
//  Domain model for a book entry displayed on the dashboard.
//

import Foundation

// MARK: - Genre

nonisolated enum Genre: String, CaseIterable, Sendable {
    case all = "All"
    case detective = "Detective"
    case drama = "Drama"
    case historical = "Historical"
    case thriller = "Thriller"
    case sciFi = "Sci-Fi"
}

// MARK: - Book

nonisolated struct Book: Hashable, Sendable {
    let id: UUID
    let title: String
    let author: String
    let coverImageName: String
    let genre: Genre

    init(title: String, author: String, coverImageName: String, genre: Genre) {
        self.id = UUID()
        self.title = title
        self.author = author
        self.coverImageName = coverImageName
        self.genre = genre
    }
}

// MARK: - BookSection

nonisolated struct BookSection: Hashable, Sendable {
    let id: UUID
    let genre: Genre
    let books: [Book]

    init(genre: Genre, books: [Book]) {
        self.id = UUID()
        self.genre = genre
        self.books = books
    }
}

// MARK: - Sample Data

extension Book {
    static let sampleBooks: [Book] = [
        Book(title: "Moby Dick", author: "Herman Melville", coverImageName: "moby_dick_cover", genre: .drama),
        Book(title: "Authority", author: "Jeff VanderMeer", coverImageName: "authority_cover", genre: .drama),
        Book(title: "1000 Black History", author: "Dr. Eliza J. Reed", coverImageName: "black_history_cover", genre: .historical),
        Book(title: "The Silent Patient", author: "Alex Michaelides", coverImageName: "silent_patient_cover", genre: .thriller),
        Book(title: "Gone Girl", author: "Gillian Flynn", coverImageName: "gone_girl_cover", genre: .detective),
        Book(title: "Sherlock Holmes", author: "Arthur C. Doyle", coverImageName: "sherlock_cover", genre: .detective),
    ]

    static func sections(for filter: Genre = .all) -> [BookSection] {
        let genres: [Genre] = [.drama, .detective, .historical, .thriller]

        return genres.compactMap { genre in
            let booksInGenre: [Book]
            if filter == .all {
                booksInGenre = sampleBooks.filter { $0.genre == genre }
            } else {
                guard genre == filter else { return nil }
                booksInGenre = sampleBooks.filter { $0.genre == genre }
            }
            guard !booksInGenre.isEmpty else { return nil }
            return BookSection(genre: genre, books: booksInGenre)
        }
    }
}
