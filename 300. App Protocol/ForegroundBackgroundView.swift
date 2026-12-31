//
//  ForegroundBackgroundView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct ForegroundBackgroundView: View {
  @Environment(\.scenePhase) private var scenePhase
  @State private var leftAt: Date?
  @State private var message = "Go to the Home screen and come back"
  @AppStorage("noteDraft") private var draft = ""            // saved on the device

  var body: some View {
    VStack(spacing: 16) {
      Text(message).font(.headline)

      TextField("Draft note", text: $draft)
        .textFieldStyle(.roundedBorder)
    }
    .padding()
    .onChange(of: scenePhase) { _, newPhase in
      switch newPhase {
      case .background:
        leftAt = .now                                   // note when the user left
        // save(draft)                                  // your own saving code goes here
      case .active:
        if let leftAt {                                 // the user is back
          let seconds = Int(Date.now.timeIntervalSince(leftAt))
          message = "You were away for \(seconds) seconds"
          // refreshData()                            // reload fresh data here
        }
      default:
        break
      }
    }
  }
}

#Preview { ForegroundBackgroundView() }

// Output: type a note. Press Home, wait 5 seconds, open the app again:
//   "You were away for 5 seconds". The draft is still in the field (@AppStorage saved it).
