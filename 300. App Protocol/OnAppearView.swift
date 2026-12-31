//
//  OnAppearView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct OnAppearView: View {
  @State private var appearCount = 0

  var body: some View {
    NavigationStack {
      VStack(spacing: 20) {
        Text("I appeared \(appearCount) time(s)")
          .font(.title2)

        NavigationLink("Open detail") {
          Text("Detail screen")
        }
      }
      .onAppear {
        appearCount += 1                                // runs EVERY time this view appears
      }
      .navigationTitle("Home")
    }
  }
}

#Preview { OnAppearView() }

// Output: "I appeared 1 time(s)". Tap Open detail, then go back: "I appeared 2 time(s)".
// Go forward and back again: 3. It runs each time the screen comes back into view.
