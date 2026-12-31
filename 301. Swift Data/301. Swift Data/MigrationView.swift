//
//  MigrationView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

// Version 1 of the app had:   var name: String
// Version 2 (this model) renames it to "title" and adds a "notes" property.

@Model
final class MigratingItem {
  @Attribute(originalName: "name") var title: String          // the OLD column was called "name": data is kept
  var notes: String = ""                                      // NEW: old rows get the default value
  var priority: Int = 1                                       // NEW, with a default value too

  init(title: String, notes: String = "", priority: Int = 1) {
    self.title = title
    self.notes = notes
    self.priority = priority
  }
}

struct MigrationView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \MigratingItem.title) private var items: [MigratingItem]

  var body: some View {
    VStack {
      List(items) { item in
        VStack(alignment: .leading) {
          Text(item.title).font(.headline)
          Text(item.notes.isEmpty ? "(no notes)" : item.notes).font(.caption).foregroundStyle(.secondary)
        }
      }
      Button("Add a sample item") {
        context.insert(MigratingItem(title: "Item \(items.count + 1)", notes: "Added in version 2"))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  MigrationView().modelContainer(for: MigratingItem.self, inMemory: true)
}

// Output: tap Add a sample item: "Item 1" with "Added in version 2".
// For a user who had version 1: their old items appear with their old names as the title,
// and "(no notes)" (the default value), and nothing is lost.
