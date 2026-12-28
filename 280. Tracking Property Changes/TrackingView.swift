//
//  TrackingView.swift
//  280. Tracking Property Changes
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

@Observable
class GameModel {
  var score = 0
  var playerName = "Nav"
}

struct ScoreLabel: View {
  let model: GameModel
  var body: some View {
    let _ = print("ScoreLabel body ran")                      // a message each time this view redraws
    Text("Score: \(model.score)")                             // reads ONLY score
  }
}

struct NameLabel: View {
  let model: GameModel
  var body: some View {
    let _ = print("NameLabel body ran")
    Text("Player: \(model.playerName)")                       // reads ONLY playerName
  }
}

struct TrackingView: View {
  @State private var model = GameModel()

  var body: some View {
    VStack(spacing: 16) {
      ScoreLabel(model: model)
      NameLabel(model: model)

      Button("Add score") { model.score += 10 }            // only ScoreLabel redraws
      Button("Change name") { model.playerName += "!" }    // only NameLabel redraws

      Button("Track by hand") { trackManually() }
    }
    .buttonStyle(.bordered)
    .padding()
  }

  // Observation OUTSIDE SwiftUI
  private func trackManually() {
    withObservationTracking {
      print("Reading score: \(model.score)")                // reads score: now tracked
    } onChange: {
      print("score is about to change")                     // called ONCE, just before the change
    }
    model.score += 1                                          // triggers the onChange message
  }
}

#Preview { TrackingView() }

// Output (console):
//   Tap "Add score":    "ScoreLabel body ran"                    <- NameLabel did NOT run
//   Tap "Change name":  "NameLabel body ran"                     <- ScoreLabel did NOT run
//   Tap "Track by hand": "Reading score: 20" then "score is about to change"
