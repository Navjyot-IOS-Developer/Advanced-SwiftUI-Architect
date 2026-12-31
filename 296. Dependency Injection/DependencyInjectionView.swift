//
//  DependencyInjectionView.swift
//  296. Dependency Injection
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

protocol PricingService {
  func price(for item: String) -> Double
}

struct LivePricingService: PricingService {
  func price(for item: String) -> Double { ["Pen": 2.0, "Backpack": 45.0][item] ?? 0 }
}

struct MockPricingService: PricingService {                     // always returns 1: easy to predict in tests
  func price(for item: String) -> Double { 1 }
}

@Observable
final class CartViewModel {
  private let pricing: any PricingService                     // received, not created here
  var items = ["Pen", "Backpack"]

  init(pricing: any PricingService = LivePricingService()) {  // the real one by default
    self.pricing = pricing
  }

  var total: Double { items.reduce(0) { $0 + pricing.price(for: $1) } }
}

struct DependencyInjectionView: View {
  @State private var viewModel: CartViewModel

  init(pricing: any PricingService = LivePricingService()) {
    _viewModel = State(initialValue: CartViewModel(pricing: pricing))   // pass it down
  }

  var body: some View {
    VStack(spacing: 12) {
      ForEach(viewModel.items, id: \.self) { Text($0) }
      Text(viewModel.total, format: .currency(code: "USD")).font(.title.bold())
    }
    .padding()
  }
}

#Preview("Live prices") { DependencyInjectionView() }
#Preview("Mock prices") { DependencyInjectionView(pricing: MockPricingService()) }

// Output: Live preview: Pen, Backpack and "$47.00".  Mock preview: Pen, Backpack and "$2.00".
// Same view and ViewModel code, a different dependency.
