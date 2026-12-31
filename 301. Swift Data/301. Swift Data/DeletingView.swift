//
//  DeletingView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

@Model
final class DeleteReminder {
  var title: String
  var isDone: Bool
  init(title: String, isDone: Bool = false) { self.title = title; self.isDone = isDone }
}

struct DeletingView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \DeleteReminder.title) private var reminders: [DeleteReminder]

  var body: some View {
    VStack {
      List {
        ForEach(reminders) { reminder in
          HStack {
            Button { reminder.isDone.toggle() } label: {
              Image(systemName: reminder.isDone ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.plain)
            Text(reminder.title).strikethrough(reminder.isDone)
          }
          .swipeActions {
            Button("Delete", role: .destructive) { context.delete(reminder) }   // one object
          }
        }
      }

      HStack {
        Button("Add samples") {
          context.insert(DeleteReminder(title: "Pay bills", isDone: true))
          context.insert(DeleteReminder(title: "Call Priya"))
          context.insert(DeleteReminder(title: "Buy milk", isDone: true))
        }
        Button("Delete completed") {
          try? context.delete(model: DeleteReminder.self, where: #Predicate { $0.isDone })   // many, with a filter
        }
        Button("Delete all", role: .destructive) {
          try? context.delete(model: DeleteReminder.self)                                       // everything
        }
      }
      .buttonStyle(.bordered)
      .padding()
    }
  }
}

#Preview {
  DeletingView().modelContainer(for: DeleteReminder.self, inMemory: true)
}

// Output: tap Add samples: Buy milk (done), Call Priya, Pay bills (done). Swipe a row: Delete.
//   "Delete completed" removes Buy milk and Pay bills. "Delete all" empties the list.
