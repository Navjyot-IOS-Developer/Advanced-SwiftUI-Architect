//
//  StateWrapperView.swift
//  257. State
//
//  Created by Nav on 24/12/26.
//

import SwiftUI

struct Profile {                                                      // a small struct can be state too
  var name: String
  var age: Int
}

struct StateWrapperView: View {
  @State private var count = 0                                      // an Int
  @State private var nickname = ""                                  // a String
  @State private var profile = Profile(name: "Nav", age: 30)        // a struct

  var body: some View {
    VStack(spacing: 16) {
      Button("Count: \(count)") { count += 1 }

      TextField("Nickname", text: $nickname)                    // $ gives a Binding to the state
        .textFieldStyle(.roundedBorder)

      Text("\(profile.name) is \(profile.age)")
      Button("Birthday") { profile.age += 1 }                   // changing one field updates the view
    }
    .padding()
  }
}

#Preview { StateWrapperView() }

// Output: a counter button, a text field and "Nav is 30".
//   Tap the counter: the number goes up. Type a nickname: it is stored. Tap Birthday: "Nav is 31".
