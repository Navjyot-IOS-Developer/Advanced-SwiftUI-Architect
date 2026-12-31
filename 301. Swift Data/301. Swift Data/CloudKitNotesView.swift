//
//  CloudKitNotesView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class SyncedNote {
  var text: String = ""                                       // a default for EVERY property
  var createdAt: Date = Date.now
  var tags: [String] = []

  init(text: String) { self.text = text }
}

struct CloudKitNotesView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \SyncedNote.createdAt, order: .reverse) private var notes: [SyncedNote]

  var body: some View {
    NavigationStack {
      List(notes) { Text($0.text) }
        .navigationTitle("Synced notes (\(notes.count))")
        .toolbar {
          Button("Add") { context.insert(SyncedNote(text: "Note from this device")) }
        }
    }
  }
}

#Preview {
  CloudKitNotesView().modelContainer(for: SyncedNote.self, inMemory: true)
}

// In your App file:
//   WindowGroup { CloudKitNotesView() }.modelContainer(for: SyncedNote.self)
//   With the iCloud capability added, SwiftData syncs automatically (cloudKitDatabase: .automatic).
//   To switch sync OFF on purpose:
//   let config = ModelConfiguration(cloudKitDatabase: .none)
//   WindowGroup { CloudKitNotesView() }.modelContainer(for: SyncedNote.self, configurations: config)

// Output: the list shows "Synced notes (0)". Tap Add on one device: after a short moment, the note shows up
// on your other devices signed in to the same iCloud account.
