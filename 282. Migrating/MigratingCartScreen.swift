//
//  MigratingCartScreen.swift
//  282. Migrating
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

// ----- BEFORE (legacy) -----
// final class CartModel: ObservableObject {
//     @Published var items: [String] = []
// }
// struct CartScreen: View {
//     @StateObject private var cart = CartModel()
//     var body: some View { CartList().environmentObject(cart) }
// }
// struct CartList: View {
//     @EnvironmentObject var cart: CartModel
//     ...
// }

// ----- AFTER (modern) -----
@Observable                                                      // was: : ObservableObject
final class CartModel {
  var items: [String] = []                                     // was: @Published var items
}

struct MigratingCartScreen: View {
  @State private var cart = CartModel()                        // was: @StateObject

  var body: some View {
    MigratedCartList()
      .environment(cart)                                   // was: .environmentObject(cart)
  }
}

struct MigratedCartList: View {
  @Environment(CartModel.self) private var cart                // was: @EnvironmentObject var cart: CartModel

  var body: some View {
    VStack(spacing: 12) {
      Text("\(cart.items.count) items").font(.headline)
      ForEach(cart.items, id: \.self) { Text($0) }
      Button("Add milk") { cart.items.append("Milk") }
        .buttonStyle(.borderedProminent)
    }
    .padding()
  }
}

#Preview { MigratingCartScreen() }

// Output: "0 items" and an [Add milk] button. Tap it: "1 items", a row "Milk", "2 items" ...
// The behavior is the same as before. The code is shorter, and views redraw less.
