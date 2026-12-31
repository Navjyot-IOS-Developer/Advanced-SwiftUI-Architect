//
//  SwiftDataIntroView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model                                                         // 1. this class can now be saved
final class QuickNote {
  var text: String
  var createdAt: Date

  init(text: String, createdAt: Date = .now) {
    self.text = text
    self.createdAt = createdAt
  }
}

struct SwiftDataIntroView: View {
  @Environment(\.modelContext) private var context            // 3. used to insert and delete
  @Query(sort: \QuickNote.createdAt, order: .reverse)         // 3. live, sorted results
  private var notes: [QuickNote]

  var body: some View {
    NavigationStack {
      List {
        ForEach(notes) { note in Text(note.text) }
          .onDelete { offsets in
            for index in offsets { context.delete(notes[index]) }
          }
      }
      .navigationTitle("Notes (\(notes.count))")
      .toolbar {
        Button("Add") { context.insert(QuickNote(text: "Note \(notes.count + 1)")) }
      }
    }
  }
}

#Preview {
  SwiftDataIntroView()
    .modelContainer(for: QuickNote.self, inMemory: true)    // 2. the storage (in memory for previews)
}
// In your real app: WindowGroup { SwiftDataIntroView() }.modelContainer(for: QuickNote.self)

// Output: an empty list titled "Notes (0)" and an Add button. Tap Add three times: "Notes (3)" with
// Note 3, Note 2, Note 1 (newest first). Swipe a note to delete it. With the real container, close the
// app and open it again: the notes are still there.
