//
//  ChildToParentView.swift
//  270. Child to Parent
//
//  Created by Nav on 27/12/26.
//

import SwiftUI

struct NameEditor: View {
  var onSave: (String) -> Void                                      // the way UP to the parent
  var onCancel: () -> Void

  @State private var draft = ""                                     // the child's OWN temporary state

  var body: some View {
    VStack(spacing: 12) {
      TextField("New name", text: $draft)
        .textFieldStyle(.roundedBorder)

      HStack {
        Button("Cancel") { onCancel() }                       // event up
        Button("Save") { onSave(draft) }                      // event up WITH a result
          .buttonStyle(.borderedProminent)
          .disabled(draft.isEmpty)
      }
    }
  }
}

struct ChildToParentView: View {
  @State private var name = "Nav"                                   // the parent owns the real value
  @State private var isEditing = false

  var body: some View {
    VStack(spacing: 20) {
      Text("Name: \(name)").font(.title2.bold())

      if isEditing {
        NameEditor(
          onSave: { newName in                              // the parent decides what to do
            name = newName
            isEditing = false
          },
          onCancel: { isEditing = false }
        )
      } else {
        Button("Edit name") { isEditing = true }
      }
    }
    .padding()
  }
}

#Preview { ChildToParentView() }

// Output: "Name: Nav" and [Edit name]. Tap it: a text field with Cancel and Save appears.
//   Type "Priya" and tap Save: the editor disappears and the top says "Name: Priya".
//   The child edited a draft, and only told the parent when the user pressed Save.
