//
//  PredicateView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class PredicateProduct {
  var name: String
  var price: Double
  var inStock: Bool
  init(name: String, price: Double, inStock: Bool) { self.name = name; self.price = price; self.inStock = inStock }
}

struct FilteredProductList: View {
  @Query private var products: [PredicateProduct]

  init(searchText: String, onlyInStock: Bool) {
    _products = Query(
      filter: #Predicate<PredicateProduct> { product in
        (searchText.isEmpty || product.name.localizedStandardContains(searchText))
        && (!onlyInStock || product.inStock)
      },
      sort: \PredicateProduct.name
    )
  }

  var body: some View {
    List(products) { product in
      HStack {
        Text(product.name)
        Spacer()
        Text(product.inStock ? "In stock" : "Sold out").font(.caption).foregroundStyle(.secondary)
      }
    }
  }
}

struct PredicateView: View {
  @Environment(\.modelContext) private var context
  @State private var searchText = ""
  @State private var onlyInStock = false

  var body: some View {
    VStack {
      TextField("Search", text: $searchText).textFieldStyle(.roundedBorder).padding(.horizontal)
      Toggle("Only in stock", isOn: $onlyInStock).padding(.horizontal)
      FilteredProductList(searchText: searchText, onlyInStock: onlyInStock)
      Button("Add sample products") {
        context.insert(PredicateProduct(name: "Pen", price: 2, inStock: true))
        context.insert(PredicateProduct(name: "Pencil", price: 1, inStock: false))
        context.insert(PredicateProduct(name: "Backpack", price: 45, inStock: true))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  PredicateView().modelContainer(for: PredicateProduct.self, inMemory: true)
}

// Output: tap Add sample products: Backpack, Pen, Pencil.
//   Type "pen": Pen and Pencil.  Turn on "Only in stock": only Pen.  Clear the search: Backpack, Pen.
