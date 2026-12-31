//
//  ModelLayerView.swift
//  291. Model Layer
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

enum ExpenseError: LocalizedError {                              // the errors of the RULES
  case emptyTitle, invalidAmount, tooLarge

  var errorDescription: String? {
    switch self {
    case .emptyTitle:     return "Please enter a title."
    case .invalidAmount:  return "The amount must be a number above zero."
    case .tooLarge:       return "The amount cannot be above 10,000."
    }
  }
}

struct ValidatedExpense {                                        // no UI, no network inside
  let title: String
  let amount: Double

  static func make(title: String, amountText: String) -> Result<ValidatedExpense, ExpenseError> {
    let cleaned = title.trimmingCharacters(in: .whitespaces)
    guard !cleaned.isEmpty else { return .failure(.emptyTitle) }
    guard let amount = Double(amountText), amount > 0 else { return .failure(.invalidAmount) }
    guard amount <= 10_000 else { return .failure(.tooLarge) }
    return .success(ValidatedExpense(title: cleaned, amount: amount))
  }
}

// A view only to TRY the model layer:
struct ModelLayerView: View {
  @State private var title = ""
  @State private var amountText = ""
  @State private var message = "Fill in the fields"

  var body: some View {
    VStack(spacing: 14) {
      TextField("Title", text: $title).textFieldStyle(.roundedBorder)
      TextField("Amount", text: $amountText).textFieldStyle(.roundedBorder).keyboardType(.decimalPad)

      Button("Check") {
        switch ValidatedExpense.make(title: title, amountText: amountText) {
        case .success(let expense):
          message = "Valid: \(expense.title), \(expense.amount)"
        case .failure(let error):
          message = error.localizedDescription
        }
      }
      .buttonStyle(.borderedProminent)

      Text(message).foregroundStyle(.secondary)
    }
    .padding()
  }
}

#Preview { ModelLayerView() }

// Output: empty fields + Check: "Please enter a title."   Title "Taxi", amount "abc": "The amount must be a number above zero."
// Title "Taxi", amount "18": "Valid: Taxi, 18.0".   Amount "50000": "The amount cannot be above 10,000."
