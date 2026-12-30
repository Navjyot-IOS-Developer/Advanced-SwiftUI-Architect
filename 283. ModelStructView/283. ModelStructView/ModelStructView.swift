//
//  ModelStructView.swift
//  283. ModelStructView
//
//  Created by Nav on 30/12/26.
//
import SwiftUI

struct Expense: Identifiable, Hashable {
  let id: UUID                                              // does not change
  var title: String                                         // can change
  var amount: Double
  var category: String
  var date: Date

  init(id: UUID = UUID(), title: String, amount: Double,
       category: String = "General", date: Date = .now) {   // defaults make creating one easy
    self.id = id
    self.title = title
    self.amount = amount
    self.category = category
    self.date = date
  }

  var isLarge: Bool { amount >= 100 }                       // a rule that belongs to the data

  mutating func applyRefund(_ value: Double) {              // changes the struct itself
    amount = max(0, amount - value)
  }

  static let samples = [                                    // handy data for previews and tests
    Expense(title: "Coffee", amount: 3.5, category: "Food"),
    Expense(title: "Laptop bag", amount: 120, category: "Shopping"),
    Expense(title: "Taxi", amount: 18, category: "Travel")
  ]
}

struct ModelStructView: View {
  @State private var expenses = Expense.samples

  var body: some View {
    List(expenses) { expense in
      HStack {
        VStack(alignment: .leading) {
          Text(expense.title).font(.headline)
          Text(expense.category).font(.caption).foregroundStyle(.secondary)
        }
        Spacer()
        Text(expense.amount, format: .currency(code: "USD"))
          .foregroundStyle(expense.isLarge ? Color.red : Color.primary)   // uses the model's rule
      }
    }
  }
}

#Preview { ModelStructView() }

// Output: a list: Coffee $3.50, Laptop bag $120.00 (in red, because it is large), Taxi $18.00.
