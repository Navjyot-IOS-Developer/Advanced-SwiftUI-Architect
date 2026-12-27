//
//  DerivedStateView.swift
//  273. Avoid Unnecessary State
//
//  Created by Nav on 27/12/26.
//

import SwiftUI

struct DerivedStateView: View {
  private let title = "Shop"                                        // never changes: a let, not @State

  @State private var items = ["Pen", "Notebook", "Backpack", "Mug"]  // the real data
  @State private var searchText = ""                                // the real input

  // ❌ WRONG: another @State "filteredItems" that you update by hand when the search changes.
  //    You will forget one place, and the screen will show old data.

  // ✅ RIGHT: calculate it. It is always correct, and there is nothing to keep in sync.
  private var filteredItems: [String] {
    searchText.isEmpty
    ? items
    : items.filter { $0.localizedCaseInsensitiveContains(searchText) }
  }

  private var summary: String {                                     // also calculated
    "\(filteredItems.count) of \(items.count) items"
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      Text(title).font(.title.bold())
      TextField("Search", text: $searchText).textFieldStyle(.roundedBorder)
      Text(summary).font(.footnote).foregroundStyle(.secondary)

      ForEach(filteredItems, id: \.self) { Text($0) }

      Button("Add Camera") { items.append("Camera") }
        .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview { DerivedStateView() }

// Output: "Shop", a search field, "4 of 4 items" and four rows.
//   Type "pa": "1 of 4 items" and only Backpack. Tap Add Camera: the count and the list stay correct.
//   There are only TWO pieces of state (items and searchText). Everything else is calculated.
