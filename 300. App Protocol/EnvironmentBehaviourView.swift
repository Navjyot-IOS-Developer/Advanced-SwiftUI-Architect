//
//  EnvironmentBehaviourView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct StatusLabel: View {
  @Environment(\.isEnabled) private var isEnabled              // set by .disabled on a PARENT

  var body: some View {
    Label(isEnabled ? "Enabled" : "Disabled",
          systemImage: isEnabled ? "checkmark.circle.fill" : "lock.fill")
    .foregroundStyle(isEnabled ? Color.green : Color.gray)
  }
}

struct EnvironmentBehaviourView: View {
  @State private var locked = false
  @Environment(\.locale) private var locale
  @Environment(\.layoutDirection) private var layoutDirection

  var body: some View {
    VStack(spacing: 18) {
      VStack(spacing: 12) {
        StatusLabel()                                    // it reads isEnabled by itself
        Button("Pay now") { }
          .buttonStyle(.borderedProminent)
      }
      .disabled(locked)                                    // disables EVERYTHING inside

      Toggle("Lock this area", isOn: $locked)

      Text("Language: \(locale.identifier)")
      Text(layoutDirection == .leftToRight ? "Left to right" : "Right to left")
        .foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { EnvironmentBehaviourView() }

// Output: a green "Enabled" label and an active [Pay now] button, a toggle, "Language: en_US" and "Left to right".
//   Turn on "Lock this area": the label becomes a grey "Disabled" with a lock, and the button is greyed out.
//   StatusLabel was told by the environment. Nobody passed it a parameter.
