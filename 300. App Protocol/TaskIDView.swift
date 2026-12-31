//
//  TaskIDView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct TaskIDView: View {
  @State private var userID = 1
  @State private var details = "Loading..."

  var body: some View {
    VStack(spacing: 20) {
      Picker("User", selection: $userID) {
        ForEach(1...3, id: \.self) { Text("User \($0)").tag($0) }
      }
      .pickerStyle(.segmented)

      Text(details).font(.title3)
    }
    .padding()
    .task(id: userID) {                                      // runs again when userID changes
      details = "Loading user \(userID)..."
      do {
        try await Task.sleep(for: .seconds(1))           // pretend to call a server
        details = "Details of user \(userID)"
      } catch {
        // The user picked another user: this old task was cancelled. Do nothing.
      }
    }
  }
}

#Preview { TaskIDView() }

// Output: at the start: "Loading user 1..." and after one second "Details of user 1".
//   Tap User 3: "Loading user 3...", then "Details of user 3".
//   Tap User 2 and quickly User 3: the request for user 2 is cancelled. Only user 3 is shown.
