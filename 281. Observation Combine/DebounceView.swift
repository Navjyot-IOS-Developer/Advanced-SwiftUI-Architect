//
//  DebounceView.swift
//  281. Observation Combine
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

struct DebounceView: View {
  @State private var query = ""
  @State private var result = "Type to search"

  var body: some View {
    VStack(spacing: 16) {
      TextField("Search", text: $query).textFieldStyle(.roundedBorder)
      Text(result).foregroundStyle(.secondary)
    }
    .padding()
    .task(id: query) {                                         // restarts when query changes; the old task is cancelled
      guard !query.isEmpty else { result = "Type to search"; return }
      try? await Task.sleep(for: .milliseconds(500))          // wait for a pause in typing
      guard !Task.isCancelled else { return }                 // the user typed again: stop
      result = "Results for \"\(query)\""
    }
  }
}

#Preview { DebounceView() }

// Output: type "swift" quickly: nothing changes while you type. Half a second after you stop:
// Results for "swift". This is the same as Combine's debounce, without Combine.
