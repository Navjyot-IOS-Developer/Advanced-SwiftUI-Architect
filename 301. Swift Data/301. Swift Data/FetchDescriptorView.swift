//
//  FetchDescriptorView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

@Model
final class FetchItem {
  var name: String
  var price: Double
  init(name: String, price: Double) { self.name = name; self.price = price }
}

func topExpensive(in context: ModelContext, limit: Int) -> [FetchItem] {
  var descriptor = FetchDescriptor<FetchItem>(
    sortBy: [SortDescriptor(\.price, order: .reverse)]            // most expensive first
  )
  descriptor.fetchLimit = limit                                     // only this many
  return (try? context.fetch(descriptor)) ?? []
}

struct FetchDescriptorView: View {
  @Environment(\.modelContext) private var context
  @State private var limit = 3
  @State private var results: [FetchItem] = []

  var body: some View {
    VStack(spacing: 14) {
      Button("Add sample data") {
        [("Pen", 2.0), ("Backpack", 45.0), ("Headphones", 99.0), ("Laptop", 999.0), ("Mug", 8.0)]
          .forEach { context.insert(FetchItem(name: $0.0, price: $0.1)) }
      }

      Stepper("Show the top \(limit)", value: $limit, in: 1...5)
      Button("Fetch") { results = topExpensive(in: context, limit: limit) }
        .buttonStyle(.borderedProminent)

      ForEach(results) { Text("\($0.name): \($0.price, format: .currency(code: "USD"))") }
    }
    .padding()
  }
}

#Preview {
  FetchDescriptorView().modelContainer(for: FetchItem.self, inMemory: true)
}

// Output: tap Add sample data, set the stepper to 3 and tap Fetch:
//   Laptop: $999.00 / Headphones: $99.00 / Backpack: $45.00

