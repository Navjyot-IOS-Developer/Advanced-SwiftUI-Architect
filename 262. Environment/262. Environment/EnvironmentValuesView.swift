//
//  EnvironmentValuesView.swift
//  262. Environment
//
//  Created by Nav on 24/12/26.
//

import SwiftUI

struct EnvironmentValuesView: View {
  @Environment(\.colorScheme) private var colorScheme            // read: light or dark
  @Environment(\.horizontalSizeClass) private var sizeClass      // read: phone or wide screen
  @Environment(\.openURL) private var openURL                    // read: a function to open links

  var body: some View {
    VStack(spacing: 16) {
      Text(colorScheme == .dark ? "Dark mode" : "Light mode")
        .font(.headline)
      Text(sizeClass == .compact ? "Compact width" : "Regular width")
        .foregroundStyle(.secondary)

      Button("Open Apple") {
        if let url = URL(string: "https://www.apple.com") { openURL(url) }
      }
      .buttonStyle(.bordered)

      Text("This text is always dark mode")                   // WRITE a value for a subtree
        .environment(\.colorScheme, .dark)
    }
    .padding()
  }
}

#Preview { EnvironmentValuesView() }

// Output: "Light mode" (or "Dark mode"), "Compact width" on an iPhone, an [Open Apple] button
// that opens Safari, and a last line that is always styled for dark mode.
