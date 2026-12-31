//
//  ScreenPhaseView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct ScenePhaseView: View {
  @Environment(\.scenePhase) private var scenePhase           // the current phase
  @State private var log: [String] = []

  var body: some View {
    VStack(spacing: 12) {
      Text("Press Home (Cmd + Shift + H) and come back")
        .font(.footnote)
        .foregroundStyle(.secondary)

      List(Array(log.enumerated()), id: \.offset) { _, line in
        Text(line)
      }
    }
    .onChange(of: scenePhase) { oldPhase, newPhase in       // runs at every change
      log.append("\(name(oldPhase)) -> \(name(newPhase))")
    }
  }

  private func name(_ phase: ScenePhase) -> String {
    switch phase {
    case .active:     return "active"
    case .inactive:   return "inactive"
    case .background: return "background"
    @unknown default: return "unknown"
    }
  }
}

#Preview { ScenePhaseView() }

// Output (run on the simulator, press Home, open the app again). The list shows, for example:
//   active -> inactive
//   inactive -> background
//   background -> inactive
//   inactive -> active
