//
//  ObservableObjectProtocolView.swift
//  265. ObservableObject (the protocol)
//
//  Created by Nav on 25/12/26.
//

import SwiftUI
import Combine

final class SettingsModel: ObservableObject {
  @Published var username = "Guest"

  var launchCount = 0 {
    willSet { objectWillChange.send() }
  }
}

struct ObservableObjectProtocolView: View {
  @StateObject private var model = SettingsModel()

    var body: some View {
      VStack(spacing: 16) {
        Text("User: \(model.username)")
        Text("Launches: \(model.launchCount)")

        Button("Change name") { model.username = "Nav" }
        Button("Count a launch") { model.launchCount += 1 }
      }
      .buttonStyle(.bordered)
    }
}

#Preview {
    ObservableObjectProtocolView()
}
