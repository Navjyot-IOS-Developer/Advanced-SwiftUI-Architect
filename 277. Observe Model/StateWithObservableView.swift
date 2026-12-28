//
//  StateWithObservableView.swift
//  277. Observe Model
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

@Observable
class HeavyModel {
  var value = 0

  init() {
    print("HeavyModel created")                          // watch the console
  }
}

struct ModelOwnerView: View {
  @State private var model = HeavyModel()                  // the FIRST object is kept

  var body: some View {
    Button("Value: \(model.value)") { model.value += 1 }
      .buttonStyle(.bordered)
  }
}

struct StateWithObservableView: View {
  @State private var redraws = 0

  var body: some View {
    VStack(spacing: 20) {
      Button("Redraw the parent (\(redraws))") { redraws += 1 }
      ModelOwnerView()                                  // rebuilt when the parent redraws
    }
    .padding()
  }
}

#Preview { StateWithObservableView() }

// Output: tap the "Value" button a few times: 1, 2, 3.
//   Tap "Redraw the parent": the value STAYS (the first model is kept),
//   but the console may print "HeavyModel created" again. The new object is discarded.
//   Lesson: the model survives, but keep init() fast and load data in .task { }.
