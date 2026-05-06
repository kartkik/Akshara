import Foundation

// MARK: - Genre

nonisolated enum Genre: String, CaseIterable, Sendable {
    case all = "All"
    case detective = "Detective"
    case drama = "Drama"
    case historical = "Historical"
    case thriller = "Thriller"
    case sciFi = "Sci-Fi"
    case other = "Other"
}

// MARK: - Book

nonisolated struct Book: Hashable, Sendable {
    let id: UUID
    let title: String
    let author: String
    let coverImageName: String?
    let coverImageData: Data?
    let genre: Genre
    let fileURL: String?

    init(id: UUID = UUID(), title: String, author: String, coverImageName: String? = nil, coverImageData: Data? = nil, genre: Genre, fileURL: String? = nil) {
        self.id = id
        self.title = title
        self.author = author
        self.coverImageName = coverImageName
        self.coverImageData = coverImageData
        self.genre = genre
        self.fileURL = fileURL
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
