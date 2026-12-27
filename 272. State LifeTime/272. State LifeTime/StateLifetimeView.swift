//
//  StateLifetimeView.swift
//  272. State LifeTime
//
//  Created by Nav on 27/12/26.
//

import SwiftUI

struct StateLifetimeView: View {
  @State private var showCounter = true
  @State private var resetID = UUID()

  var body: some View {
    VStack(spacing: 20) {
      Toggle("Show the counter", isOn: $showCounter)

      if showCounter {
        CounterBox()
          .id(resetID)                                      // a new id = a brand new view
      }

      Button("Reset with a new id") { resetID = UUID() }
        .buttonStyle(.bordered)
    }
    .padding()
  }
}

struct CounterBox: View {
  @State private var count = 0                                      // lives with THIS view's identity

  var body: some View {
    Button("Count: \(count)") { count += 1 }
      .buttonStyle(.borderedProminent)
  }
}

#Preview { StateLifetimeView() }

// Output: tap Count a few times: it shows 1, 2, 3.
//   Tap "Reset with a new id": back to "Count: 0" (a new view).
//   Turn the toggle off and on again: the counter is gone, then returns at 0 (the state was destroyed).
