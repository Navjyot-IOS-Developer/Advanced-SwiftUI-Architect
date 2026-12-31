//
//  MVVMView.swift
//  290. MVVM Architecture
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

// MODEL: the data
struct Note: Identifiable {
  let id = UUID()
  var text: String
}

// VIEWMODEL: the state and the actions of the screen
@Observable
final class NotesViewModel {
  var notes: [Note] = []
  var draft = ""

  var canAdd: Bool {                                         // state for the Add button
    !draft.trimmingCharacters(in: .whitespaces).isEmpty
  }

  func addNote() {                                           // an action (an "intent")
    guard canAdd else { return }
    notes.append(Note(text: draft.trimmingCharacters(in: .whitespaces)))
    draft = ""
  }

  func delete(at offsets: IndexSet) {
    notes.remove(atOffsets: offsets)
  }
}

// VIEW: only layout. It reads the state and calls the actions
struct MVVMView: View {
  @State private var viewModel = NotesViewModel()

  var body: some View {
    VStack {
      HStack {
        TextField("New note", text: $viewModel.draft)
          .textFieldStyle(.roundedBorder)
        Button("Add") { viewModel.addNote() }
          .disabled(!viewModel.canAdd)
      }
      .padding()

      List {
        ForEach(viewModel.notes) { Text($0.text) }
          .onDelete(perform: viewModel.delete)
      }
    }
  }
}

#Preview { MVVMView() }

// Output: a text field and a greyed-out [Add] button. Type "Buy milk": the button turns active.
//   Tap Add: the note appears in the list and the field clears. Swipe a note left to delete it.
