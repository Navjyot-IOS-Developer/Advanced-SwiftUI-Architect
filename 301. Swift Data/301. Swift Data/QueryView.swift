//
//  QueryView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

@Model
final class QueryBook {
  var title: String
  var year: Int
  init(title: String, year: Int) { self.title = title; self.year = year }
}

struct BookList: View {
  @Query private var books: [QueryBook]

  init(sortByTitle: Bool) {                                         // change the query from OUTSIDE
    let descriptors = sortByTitle
    ? [SortDescriptor(\QueryBook.title)]
    : [SortDescriptor(\QueryBook.year, order: .reverse)]
    _books = Query(sort: descriptors)                             // set the query in init
  }

  var body: some View {
    List(books) { book in
      HStack { Text(book.title); Spacer(); Text(String(book.year)).foregroundStyle(.secondary) }
    }
  }
}

struct QueryView: View {
  @Environment(\.modelContext) private var context
  @State private var sortByTitle = true

  var body: some View {
    VStack {
      Toggle("Sort by title (off = newest first)", isOn: $sortByTitle).padding(.horizontal)
      BookList(sortByTitle: sortByTitle)
      Button("Add sample books") {
        context.insert(QueryBook(title: "Swift Basics", year: 2021))
        context.insert(QueryBook(title: "SwiftUI Guide", year: 2023))
        context.insert(QueryBook(title: "Concurrency", year: 2022))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  QueryView().modelContainer(for: QueryBook.self, inMemory: true)
}

// Output: tap Add sample books. With the toggle ON: Concurrency, Swift Basics, SwiftUI Guide (A to Z).
// Turn it OFF: SwiftUI Guide 2023, Concurrency 2022, Swift Basics 2021 (newest first).
