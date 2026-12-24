//
//  ObservedObjectView.swift
//  260. Observed Object
//
//  Created by Nav on 24/12/26.
//

import SwiftUI

final class ScoreModel: ObservableObject {
  @Published var score = 0
}

struct ScoreDisplay: View {
  @ObservedObject var model: ScoreModel                       // passed in, NOT created here

  var body: some View {
    Text("Score: \(model.score)").font(.title)
  }
}

struct ObservedObjectView: View {
  @StateObject private var model = ScoreModel()               // the parent creates and owns it

  var body: some View {
    VStack(spacing: 16) {
      ScoreDisplay(model: model)                          // pass the SAME object down
      Button("Score +10") { model.score += 10 }
        .buttonStyle(.bordered)
    }
  }
}

#Preview { ObservedObjectView() }

// Output: "Score: 0" and a [Score +10] button. Tap it: the text inside the CHILD view updates,
// because the child is watching the same model object.
// BUG to avoid: writing `@ObservedObject var model = ScoreModel()` inside the view that CREATES it.
// The model would be created again every time the view is rebuilt, and the score would reset.
