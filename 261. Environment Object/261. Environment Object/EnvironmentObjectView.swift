//
//  EnvironmentObjectView.swift
//  261. Environment Object
//
//  Created by Nav on 24/12/26.
//

import SwiftUI
import Combine

final class CartModel: ObservableObject {
  @Published var items: [String] = []
}

struct CartBadge: View {
  @EnvironmentObject var cart: CartModel                       // found in the environment

  var body: some View {
    Label("\(cart.items.count)", systemImage: "cart.fill")
  }
}

struct AddMilkButton: View {
  @EnvironmentObject var cart: CartModel                       // the SAME object

  var body: some View {
    Button("Add milk") { cart.items.append("Milk") }
      .buttonStyle(.borderedProminent)
  }
}

struct EnvironmentObjectView: View {
  @StateObject private var cart = CartModel()                  // created once, at the top

  var body: some View {
    VStack(spacing: 20) {
      CartBadge()                                          // no parameters needed
      AddMilkButton()
    }
    .environmentObject(cart)                                 // put it in the environment
  }
}

#Preview { EnvironmentObjectView() }

// Output: a cart icon with 0 and an [Add milk] button. Tap it: the badge shows 1, 2, 3 ...
// Two different views changed together, and we never passed the cart to them by hand.
