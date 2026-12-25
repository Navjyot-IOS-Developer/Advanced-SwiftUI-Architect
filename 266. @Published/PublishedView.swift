//
//  PublishedView.swift
//  266. @Published
//
//  Created by Nav on 25/12/26.
//

import SwiftUI
import Combine

final class SearchModel: ObservableObject {
  @Published var items = ["Pen", "Notebook", "Backpack", "Mug"]   // the data
  @Published var searchText = ""                                   // changes while the user types

  var filteredItems: [String] {                                    // calculated, so NOT @Published
    searchText.isEmpty
    ? items
    : items.filter { $0.localizedCaseInsensitiveContains(searchText) }
  }
}

struct PublishedView: View {
  @StateObject private var model = SearchModel()

  var body: some View {
    VStack(spacing: 12) {
      TextField("Search", text: $model.searchText)            // $ gives a binding to a @Published value
        .textFieldStyle(.roundedBorder)

      ForEach(model.filteredItems, id: \.self) { Text($0) }

      Button("Add Camera") { model.items.append("Camera") }   // appending also announces
        .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { PublishedView() }

// Output: a search field and four rows. Type "pa": only "Backpack" stays.
// Clear it and tap Add Camera: a fifth row "Camera" appears.
