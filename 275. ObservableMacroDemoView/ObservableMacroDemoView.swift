//
//  ObservableMacroDemoView.swift
//  275. ObservableMacroDemoView
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

@Observable
class CounterModel {
  var count = 0                                          // tracked
  var step = 1                                           // tracked
  @ObservationIgnored var debugName = "counter"          // NOT tracked: changing it never redraws

  var doubled: Int { count * 2 }                         // computed: updates when count changes

  func increase() {
    count += step
    debugName = "changed \(count) times"               // no redraw needed for this
  }
}

struct ObservableMacroDemoView: View {
  @State private var model = CounterModel()

  var body: some View {
    VStack(spacing: 16) {
      Text("Count: \(model.count)   Doubled: \(model.doubled)")
        .font(.title3.bold())

      Stepper("Step: \(model.step)", value: $model.step, in: 1...5)   // $ works: the view owns the model

      Button("Increase") { model.increase() }
        .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { ObservableMacroDemoView() }

// Output: "Count: 0   Doubled: 0". Set Step to 3 and tap Increase twice:
// "Count: 6   Doubled: 12". The text updates because it reads count and doubled.
