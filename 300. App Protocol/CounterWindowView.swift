//
//  CounterWindowView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

// @main
struct WindowGroupApp: App {
  var body: some Scene {
    WindowGroup("Counter", id: "counter") {                 // a title and an id for this group
      CounterWindowView()
    }
  }
}

struct CounterWindowView: View {
  @State private var count = 0                               // each WINDOW gets its OWN count

  var body: some View {
    VStack(spacing: 16) {
      Text("Count: \(count)").font(.largeTitle.bold())
      Button("Add 1") { count += 1 }
        .buttonStyle(.borderedProminent)
    }
  }
}

#Preview { CounterWindowView() }

// Output: "Count: 0" and an [Add 1] button.
//   On an iPad with two windows side by side (Split View), each window counts on its own:
//   adding in one window does not change the other. They share code, not state.
