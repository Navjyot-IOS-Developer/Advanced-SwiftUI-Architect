//
//  ObservableClassView.swift
//  276. Observable Classes
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

struct Todo: Identifiable {                                      // an item: a struct
  let id = UUID()
  var title: String
  var isDone = false
}

@Observable
final class TodoStore {                                          // the store: a class
  private(set) var todos: [Todo] = [
    Todo(title: "Buy milk"),
    Todo(title: "Call Priya", isDone: true)
  ]
  var remaining: Int { todos.filter { !$0.isDone }.count }      // a rule lives in the class

  func add(_ title: String) {
    let cleaned = title.trimmingCharacters(in: .whitespaces)
    guard !cleaned.isEmpty else { return }
    todos.append(Todo(title: cleaned))
  }

  func toggle(_ todo: Todo) {
    guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
    todos[index].isDone.toggle()
  }
}
struct ObservableClassView: View {
  @State private var store = TodoStore()
  @State private var newTitle = ""

  var body: some View {
    VStack(spacing: 12) {
      Text("\(store.remaining) tasks left").font(.headline)

      List(store.todos) { todo in
        Button {
          store.toggle(todo)
        } label: {
          Label(todo.title, systemImage: todo.isDone ? "checkmark.circle.fill" : "circle")
            .foregroundStyle(todo.isDone ? Color.green : Color.primary)
        }
      }

      HStack {
        TextField("New task", text: $newTitle).textFieldStyle(.roundedBorder)
        Button("Add") { store.add(newTitle); newTitle = "" }
      }
      .padding(.horizontal)
    }
  }
}

#Preview { ObservableClassView() }

// Output: "1 tasks left", a list with "Buy milk" (empty circle) and "Call Priya" (green check).
//   Tap Buy milk: it gets a check and the top says "0 tasks left".
//   Type a task and tap Add: it appears, and the count goes up.
