//
//  CodableModelView.swift
//  286. Codable Model
import SwiftUI

struct CodableProduct: Codable, Identifiable {
  let id: Int
  let name: String
  let unitPrice: Double
  let inStock: Bool

  enum CodingKeys: String, CodingKey {                       // JSON uses snake_case, we use camelCase
    case id, name
    case unitPrice = "unit_price"
    case inStock = "in_stock"
  }
}
struct CodableModelView: View {
  @State private var products: [CodableProduct] = []
  @State private var encodedText = ""

  private let json = """
    [
      {"id": 1, "name": "Headphones", "unit_price": 99.0, "in_stock": true},
      {"id": 2, "name": "Backpack", "unit_price": 45.5, "in_stock": false}
    ]
    """

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      ForEach(products) { product in
        Text("\(product.name): \(product.unitPrice, format: .currency(code: "USD")) \(product.inStock ? "in stock" : "sold out")")
      }
      Button("Encode back to JSON") { encodeProducts() }
        .buttonStyle(.bordered)
      Text(encodedText).font(.system(.caption, design: .monospaced))
    }
    .padding()
    .onAppear { decodeProducts() }
  }

  private func decodeProducts() {                            // JSON text -> models
    do {
      products = try JSONDecoder().decode([CodableProduct].self, from: Data(json.utf8))
    } catch {
      encodedText = "Decode error: \(error.localizedDescription)"
    }
  }
  private func encodeProducts() {                            // models -> JSON text
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.sortedKeys]
    if let data = try? encoder.encode(products) {
      encodedText = String(data: data, encoding: .utf8) ?? ""
    }
  }
}
#Preview { CodableModelView() }

// Output: "Headphones: $99.00 in stock" and "Backpack: $45.50 sold out".
//   Tap the button: the models are turned back into JSON text with the snake_case names.
