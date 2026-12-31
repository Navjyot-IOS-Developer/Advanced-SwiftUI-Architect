//
//  ModelContextView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class ContextTodo {
  var title: String
  init(title: String) { self.title = title }
}

struct ModelContextView: View {
  @Environment(\.modelContext) private var context
  @Query private var todos: [ContextTodo]
  @State private var message = ""

  var body: some View {
    VStack(spacing: 14) {
      Text("In the store: \(todos.count)").font(.title3.bold())

      Button("Insert") { context.insert(ContextTodo(title: "Todo \(todos.count + 1)")) }

      Button("Save now") {                                            // normally not needed (autosave)
        do { try context.save(); message = "Saved" }
        catch { message = error.localizedDescription }
      }

      Button("Count with fetchCount") {                               // count WITHOUT loading the objects
        let count = (try? context.fetchCount(FetchDescriptor<ContextTodo>())) ?? 0
        message = "fetchCount says \(count)"
      }

      Button("Delete all", role: .destructive) {
        try? context.delete(model: ContextTodo.self)                // remove every ContextTodo
        message = "All deleted"
      }

      Text(message).foregroundStyle(.secondary)
    }
    .buttonStyle(.bordered)
  }
}

#Preview {
  ModelContextView().modelContainer(for: ContextTodo.self, inMemory: true)
}

// Output: tap Insert a few times: "In the store: 3". "Count with fetchCount": "fetchCount says 3".
// "Delete all": "In the store: 0" and "All deleted".
