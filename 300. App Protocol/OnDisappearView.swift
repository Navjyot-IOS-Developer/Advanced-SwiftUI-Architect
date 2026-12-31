//
//  OnDisappearView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct DraftEditor: View {
  var onLeave: (String) -> Void                               // tell the parent what was typed
  @State private var text = ""

  var body: some View {
    TextField("Write a draft", text: $text)
      .textFieldStyle(.roundedBorder)
      .onDisappear {
        onLeave(text)                                   // runs when this view goes away
      }
  }
}

struct OnDisappearView: View {
  @State private var showEditor = true
  @State private var status = "Nothing saved yet"

  var body: some View {
    VStack(spacing: 20) {
      Toggle("Show the editor", isOn: $showEditor)

      if showEditor {
        DraftEditor { draft in status = "Saved: \(draft)" }
      }

      Text(status).foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { OnDisappearView() }

// Output: type "Hello" in the editor, then turn the toggle off:
// the editor disappears and the text below says "Saved: Hello".
