//
//  ForegroundModifiersView.swift
//  251. ForegroundModifiersView
//
//  Created by Nav on 21/12/26.
//

import SwiftUI

struct ForegroundModifiersView: View {
  var body: some View {
    VStack(spacing: 18) {
      Text("Red text").foregroundStyle(.red)                           // a color
      Text("Secondary text").foregroundStyle(.secondary)               // a hierarchy (adapts to dark mode)

      Text("Gradient")                                                  // a gradient as the color
        .font(.largeTitle.bold())
        .foregroundStyle(LinearGradient(colors: [.pink, .orange],
                                        startPoint: .leading, endPoint: .trailing))

      Image(systemName: "person.crop.circle.badge.checkmark")           // two layers, two styles
        .font(.system(size: 50))
        .symbolRenderingMode(.palette)
        .foregroundStyle(.blue, .green)

      VStack {                                                           // flows down to the children
        Text("Child one")
        Text("Child two")
      }
      .foregroundStyle(.purple)
    }
  }
}

#Preview { ForegroundModifiersView() }

// Output: red text, grey text, big pink-to-orange text, a blue person with a green badge,
// and two purple lines.
