//
//  ObservableMacroView.swift
//  263. Observable
//
//  Created by Nav on 24/12/26.
//

import SwiftUI

@Observable
class GameStore {
  var score = 0
  var playerName = "Nav"
  func addPoints() { score += 10 }
}
struct ScoreText: View {
  let store: GameStore

  var body: some View {
    Text("Score: \(store.score)").font(.largeTitle)
  }
}
struct ObservableMacroView: View {
  @State private var store = GameStore()

  var body: some View {
    VStack(spacing: 16) {
      Text("Player: \(store.playerName)")
      ScoreText(store: store)
      Button("+10 points") { store.addPoints() }
        .buttonStyle(.borderedProminent)
    }
  }
}

#Preview {
    ObservableMacroView()
}
