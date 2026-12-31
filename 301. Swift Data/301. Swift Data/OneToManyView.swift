//
//  OneToManyView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class ShopCategory {
  var name: String
  @Relationship(deleteRule: .cascade, inverse: \ShopItem.category)
  var items: [ShopItem] = []

  var total: Double { items.reduce(0) { $0 + $1.price } }          // a calculation over the children

  init(name: String) { self.name = name }
}

@Model
final class ShopItem {
  var name: String
  var price: Double
  var category: ShopCategory?
  init(name: String, price: Double) { self.name = name; self.price = price }
}

struct OneToManyView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \ShopCategory.name) private var categories: [ShopCategory]

  var body: some View {
    VStack {
      List {
        ForEach(categories) { category in
          Section {
            // The children of a relationship have no fixed order, so sort them yourself
            ForEach(category.items.sorted { $0.name < $1.name }) { item in
              HStack { Text(item.name); Spacer(); Text(item.price, format: .currency(code: "USD")) }
            }
            Button("Add an item") {
              let item = ShopItem(name: "Item \(category.items.count + 1)", price: 10)
              context.insert(item)
              item.category = category
            }
          } header: {
            Text("\(category.name): \(category.total, format: .currency(code: "USD"))")
          }
        }
      }
      Button("Add category") { context.insert(ShopCategory(name: "Category \(categories.count + 1)")) }
        .buttonStyle(.borderedProminent)
        .padding()
    }
  }
}

#Preview {
  OneToManyView().modelContainer(for: [ShopCategory.self, ShopItem.self], inMemory: true)
}

// Output: tap Add category, then "Add an item" three times:
//   CATEGORY 1: $30.00  with Item 1, Item 2, Item 3 (each $10.00). The header total updates by itself.
