//
//  SharingStateView.swift
//  271. Sharing State Between View
//
//  Created by Nav on 27/12/26.
//

import SwiftUI

@Observable
class SharedCart {
  var items: [String] = []
}

struct SharedCartBadge: View {
  @Environment(SharedCart.self) private var cart                    // found in the environment (17)

  var body: some View {
    Label("\(cart.items.count)", systemImage: "cart.fill")
      .font(.title2)
  }
}

struct SharedAddButton: View {
  @Environment(SharedCart.self) private var cart                    // the SAME object

  var body: some View {
    Button("Add milk") { cart.items.append("Milk") }
      .buttonStyle(.borderedProminent)
  }
}

struct SharingStateView: View {
  @State private var cart = SharedCart()                            // created once, at the top

  var body: some View {
    VStack(spacing: 24) {
      SharedCartBadge()                                         // no parameters, no passing
      SharedAddButton()
    }
    .environment(cart)                                            // share with every view below
  }
}

#Preview { SharingStateView() }

// Output: a cart icon with 0 and an [Add milk] button. Tap it: the badge shows 1, 2, 3 ...
// The two views do not know each other. They share the same SharedCart object.
