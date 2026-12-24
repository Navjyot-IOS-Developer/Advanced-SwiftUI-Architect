//
//  StateObjectView.swift
//  259. StateObject
//
//  Created by Nav on 24/12/26.
//

// use 16 ios

import SwiftUI

final class CounterModel: ObservableObject {                     // a model for the view
  @Published var count = 0                                     // changes are announced
  func increase() { count += 1 }
}

struct StateObjectView: View {
  @StateObject private var model = CounterModel()              // created ONCE, owned by this view

  var body: some View {
    VStack(spacing: 16) {
      Text("Count: \(model.count)").font(.largeTitle)
      Button("Add 1") { model.increase() }
        .buttonStyle(.borderedProminent)
    }
  }
}

#Preview { StateObjectView() }

// Output: "Count: 0" and an [Add 1] button. Tap it: the number goes up.
// The count survives even if SwiftUI rebuilds the view, because the model lives outside the struct.
