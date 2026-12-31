//
//  OnChangeView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct OnChangeView: View {
  @State private var quantity = 1
  @State private var log = "No change yet"

  var body: some View {
    VStack(spacing: 20) {
      Stepper("Quantity: \(quantity)", value: $quantity, in: 1...20)
      Text(log).foregroundStyle(.secondary)
    }
    .padding()
    .onChange(of: quantity, initial: true) { oldValue, newValue in   // initial: true = also run now
      log = "Changed from \(oldValue) to \(newValue)"
      if newValue > 10 {
        quantity = 10                                            // react: keep it in range
        log = "Maximum is 10"
      }
    }
  }
}

#Preview { OnChangeView() }

// Output: at the start (because of initial: true): "Changed from 1 to 1".
//   Tap +: "Changed from 1 to 2", "Changed from 2 to 3" ...
//   Go past 10: the value snaps back to 10 and the text says "Maximum is 10".
