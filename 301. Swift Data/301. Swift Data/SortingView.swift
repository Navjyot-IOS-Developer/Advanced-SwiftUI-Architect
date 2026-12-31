//
//  SortingView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class SortedMovie {
  var title: String
  var rating: Double
  var year: Int
  init(title: String, rating: Double, year: Int) { self.title = title; self.rating = rating; self.year = year }
}

enum MovieSort: String, CaseIterable, Identifiable {            // a fixed list of sort choices
  case title = "Title", rating = "Rating", newest = "Newest"

  var id: Self { self }

  var descriptors: [SortDescriptor<SortedMovie>] {
    switch self {
    case .title:
      return [SortDescriptor(\.title, comparator: .localizedStandard)]     // natural A to Z
    case .rating:
      return [SortDescriptor(\.rating, order: .reverse),                   // best first...
              SortDescriptor(\.title)]                                      // ...ties by title
    case .newest:
      return [SortDescriptor(\.year, order: .reverse)]
    }
  }
}

struct MovieList: View {
  @Query private var movies: [SortedMovie]

  init(sort: MovieSort) {
    _movies = Query(sort: sort.descriptors)                                  // sort chosen from outside
  }

  var body: some View {
    List(movies) { movie in
      HStack {
        Text(movie.title)
        Spacer()
        Text("\(movie.rating, specifier: "%.1f")  \(String(movie.year))").foregroundStyle(.secondary)
      }
    }
  }
}

struct SortingView: View {
  @Environment(\.modelContext) private var context
  @State private var sort = MovieSort.title

  var body: some View {
    VStack {
      Picker("Sort", selection: $sort) {
        ForEach(MovieSort.allCases) { Text($0.rawValue).tag($0) }
      }
      .pickerStyle(.segmented)
      .padding(.horizontal)

      MovieList(sort: sort)

      Button("Add sample movies") {
        context.insert(SortedMovie(title: "Sky", rating: 8.1, year: 2019))
        context.insert(SortedMovie(title: "Bridge", rating: 9.0, year: 2015))
        context.insert(SortedMovie(title: "Ocean", rating: 8.1, year: 2022))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  SortingView().modelContainer(for: SortedMovie.self, inMemory: true)
}

// Output: tap Add sample movies.
//   Title:  Bridge, Ocean, Sky.
//   Rating: Bridge 9.0, Ocean 8.1, Sky 8.1 (the tie is broken by title).
//   Newest: Ocean 2022, Sky 2019, Bridge 2015.
