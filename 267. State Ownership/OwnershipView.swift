//
//  OwnershipView.swift
//  267. State Ownership
//
//  Created by Nav on 25/12/26.
//

import SwiftUI

struct OwnershipView: View {
  @State private var count = 0                                      // the ONE owner

  var body: some View {
    VStack(spacing: 18) {
      Button("Parent count: \(count)") { count += 1 }

      CopyChild(startValue: count)                              // ❌ a COPY
      LinkedChild(value: count)                                 // ✅ reads the owner's value
      EditingChild(value: $count)                               // ✅ can change the owner's value
    }
    .buttonStyle(.borderedProminent)
    .padding()
  }
}

struct CopyChild: View {
  @State private var count: Int                                     // a SECOND owner!
  init(startValue: Int) { _count = State(initialValue: startValue) } // used only the FIRST time
  var body: some View { Text("Copy: \(count)") }
}

struct LinkedChild: View {
  let value: Int                                                    // borrowed, read-only
  var body: some View { Text("Linked: \(value)") }
}

struct EditingChild: View {
  @Binding var value: Int                                           // borrowed, with a way to change it
  var body: some View { Button("Child adds 10") { value += 10 } }
}

#Preview { OwnershipView() }

// Output: tap "Parent count" three times:
//   Copy: 0        <- stuck at the first value (the bug)
//   Linked: 3      <- always correct
//   Tap "Child adds 10": the parent shows 13 and Linked shows 13, Copy still shows 0.
