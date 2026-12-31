//
//  TaskModifierView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct TaskChild: View {
  var onFinish: (String) -> Void

  var body: some View {
    ProgressView("Loading...")
      .task {                                              // starts when the view appears
        do {
          try await Task.sleep(for: .seconds(2))       // pretend to load for 2 seconds
          onFinish("Loaded")
        } catch {
          onFinish("Cancelled")                        // the view left, so the task was cancelled
        }
      }
  }
}

struct TaskModifierView: View {
  @State private var showLoader = false
  @State private var status = "Tap the button"

  var body: some View {
    VStack(spacing: 20) {
      Text(status).font(.headline)

      Button(showLoader ? "Hide loader" : "Show loader") { showLoader.toggle() }
        .buttonStyle(.borderedProminent)

      if showLoader {
        TaskChild { status = $0 }
      }
    }
    .padding()
  }
}

#Preview { TaskModifierView() }

// Output: tap "Show loader": a spinner. Wait two seconds: the text says "Loaded".
//   Tap "Show loader" again, then "Hide loader" within two seconds: the text says "Cancelled".
//   .task cancelled the work by itself when the view went away.
