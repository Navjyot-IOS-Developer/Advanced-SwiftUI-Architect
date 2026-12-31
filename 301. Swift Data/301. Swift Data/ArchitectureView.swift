//
//  ArchitectureView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class ArchNote {
  var text: String
  init(text: String) { self.text = text }
}

struct ArchitectureView: View {
  @Environment(\.modelContext) private var context            // the MAIN context (the UI's desk)
  @Query private var notes: [ArchNote]

  var body: some View {
    VStack(spacing: 16) {
      Text("Notes in the store: \(notes.count)").font(.title3.bold())

      Button("Add with the main context") {
        context.insert(ArchNote(text: "Main"))              // auto-saved
      }

      Button("Add with my own context") {
        let ownContext = ModelContext(context.container)    // another desk on the SAME storage
        ownContext.insert(ArchNote(text: "Own"))
        try? ownContext.save()                              // a new context is saved BY HAND
      }
    }
    .buttonStyle(.bordered)
  }
}

#Preview {
  ArchitectureView().modelContainer(for: ArchNote.self, inMemory: true)
}

// Output: "Notes in the store: 0". Tap either button: the number goes up, because @Query shows what is
// in the store, whichever context saved it. The second context needs an explicit save().
