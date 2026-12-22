//
//  UnderstandingStateView.swift
//  256. UnderstandingStateView
//
//  Created by Nav on 22/12/26.
//

import SwiftUI

struct UnderstandingStateView: View {
  @State private var isOn = false                                  // the ONE piece of state

  var body: some View {
    VStack(spacing: 20) {
      Image(systemName: isOn ? "lightbulb.fill" : "lightbulb")  // the screen DEPENDS on isOn
        .font(.system(size: 60))
        .foregroundStyle(isOn ? Color.yellow : Color.gray)

      Text(isOn ? "The light is ON" : "The light is OFF")

      Button(isOn ? "Turn off" : "Turn on") {
        isOn.toggle()                                         // we change the DATA, not the screen
      }
      .buttonStyle(.borderedProminent)
    }
  }
}

#Preview { UnderstandingStateView() }

// Output: a grey lightbulb outline, "The light is OFF" and a [Turn on] button.
//   Tap the button: isOn becomes true, SwiftUI runs body again, and the screen shows
//   a yellow filled bulb, "The light is ON" and a [Turn off] button.
//   We never wrote "change the icon" or "change the text". We only changed isOn.
