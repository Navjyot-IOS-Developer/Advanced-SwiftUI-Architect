//
//  SwiftUIView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

@Model
final class RelAuthor {
  var name: String
  @Relationship(deleteRule: .cascade, inverse: \RelBook.author)    // the link, and what happens on delete
  var books: [RelBook] = []
  init(name: String) { self.name = name }
}

@Model
final class RelBook {
  var title: String
  var author: RelAuthor?                                          // the other side of the link
  init(title: String) { self.title = title }
}

struct RelationshipsView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \RelAuthor.name) private var authors: [RelAuthor]

  var body: some View {
    VStack {
      List {
        ForEach(authors) { author in
          Section(author.name) {
            ForEach(author.books) { Text($0.title) }
            Button("Add a book") {
              let book = RelBook(title: "Book \(author.books.count + 1)")
              context.insert(book)                    // 1. insert it
              book.author = author                    // 2. then link it: author.books updates too
            }
          }
        }
      }
      Button("Add an author") { context.insert(RelAuthor(name: "Author \(authors.count + 1)")) }
        .buttonStyle(.borderedProminent)
        .padding()
    }
  }
}

#Preview {
  RelationshipsView().modelContainer(for: [RelAuthor.self, RelBook.self], inMemory: true)
}

// Output: tap Add an author, then "Add a book" twice under "Author 1":
//   AUTHOR 1 / Book 1 / Book 2 / [Add a book].
//   We only set book.author. The author's books list followed by itself.

