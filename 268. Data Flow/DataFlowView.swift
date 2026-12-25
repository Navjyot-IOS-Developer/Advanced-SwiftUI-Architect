//
//  DataFlowView.swift
//  268. Data Flow
//
//  Created by Nav on 25/12/26.
//

import SwiftUI

struct DataFlowView: View {
  @State private var quantity = 1                                   // owned here
  private let unitPrice = 20.0                                      // a constant that flows DOWN

  var body: some View {
    VStack(spacing: 16) {
      Text("Total: \(Double(quantity) * unitPrice, format: .currency(code: "USD"))")
        .font(.title2.bold())                                 // calculated from the owner's state

      QuantitySection(quantity: $quantity, unitPrice: unitPrice)
    }
    .padding()
  }
}

struct QuantitySection: View {
  @Binding var quantity: Int                                        // passed through
  let unitPrice: Double                                             // read only

  var body: some View {
    VStack(spacing: 10) {
      Text("Unit price: \(unitPrice, format: .currency(code: "USD"))")
      QuantityRow(quantity: $quantity)                          // pass the binding further down
    }
  }
}

struct QuantityRow: View {
  @Binding var quantity: Int                                        // the view where the user acts

  var body: some View {
    Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
  }
}

#Preview { DataFlowView() }

// Output: "Total: $20.00", "Unit price: $20.00" and a stepper "Quantity: 1".
//   Tap + two times (the stepper is two levels deep): "Quantity: 3" and the TOP text updates to "Total: $60.00".
