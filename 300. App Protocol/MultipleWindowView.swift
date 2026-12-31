//
//  MultipleWindowView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct MultipleWindowsView: View {
  @Environment(\.openWindow) private var openWindow            // a function that opens a window
  @Environment(\.supportsMultipleWindows) private var supportsMultipleWindows

  var body: some View {
    VStack(spacing: 20) {
      Text(supportsMultipleWindows ? "This device supports windows" : "One window only (iPhone)")
        .foregroundStyle(.secondary)

      Button("Open a note window") {
        openWindow(id: "note", value: "Note 1")           // open the window type "note" with data
      }
      .buttonStyle(.borderedProminent)
      .disabled(!supportsMultipleWindows)
    }
  }
}

// @main
struct MultiWindowApp: App {
  var body: some Scene {
    WindowGroup { MultipleWindowsView() }                    // the main window

    WindowGroup("Note", id: "note", for: String.self) { $title in   // a second kind of window
      Text(title ?? "Empty note")
        .font(.title)
        .padding()
    }
  }
}

#Preview { MultipleWindowsView() }

// Output: on an iPad with multiple windows enabled: "This device supports windows" and a button.
//   Tap it: a new window opens showing "Note 1". On an iPhone the button is disabled.
