//
//  StateRestorationView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct StateRestorationView: View {
  @SceneStorage("selectedTab") private var selectedTab = 0     // restored for this window
  @SceneStorage("draftText") private var draftText = ""        // restored for this window

  var body: some View {
    TabView(selection: $selectedTab) {
      VStack(spacing: 16) {
        Text("Write something").font(.headline)
        TextField("Draft", text: $draftText)
          .textFieldStyle(.roundedBorder)
          .padding(.horizontal)
      }
      .tabItem { Label("Write", systemImage: "pencil") }
      .tag(0)

      Text("Second tab")
        .tabItem { Label("Other", systemImage: "star") }
        .tag(1)
    }
  }
}

#Preview { StateRestorationView() }

// Output: type a draft and choose the "Other" tab. Press Home (so iOS saves the state),
//   stop the app in Xcode, and run it again: it opens on the "Other" tab, and the draft is still there
//   when you go back to the first tab.
// If the user force-quits the app from the app switcher, iOS clears the saved state on purpose.
