//
//  RelationshipsView.swift
//  288. Model Relationships
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct ExpenseCategory: Identifiable {
  let id: Int
  let name: String
  let icon: String
}

struct RelatedExpense: Identifiable {
  let id = UUID()
  let title: String
  let amount: Double
  let categoryID: Int                                          // the link to a category
}

struct ExpenseBook {                                             // keeps the relationships in one place
  let categories: [ExpenseCategory]
  let expenses: [RelatedExpense]

  func expenses(in category: ExpenseCategory) -> [RelatedExpense] {
    expenses.filter { $0.categoryID == category.id }
  }
  func total(in category: ExpenseCategory) -> Double {
    expenses(in: category).reduce(0) { $0 + $1.amount }
  }
}

struct RelationshipsView: View {
  private let book = ExpenseBook(
    categories: [ExpenseCategory(id: 1, name: "Food", icon: "fork.knife"),
                 ExpenseCategory(id: 2, name: "Travel", icon: "airplane")],
    expenses: [RelatedExpense(title: "Coffee", amount: 3.5, categoryID: 1),
               RelatedExpense(title: "Lunch", amount: 12, categoryID: 1),
               RelatedExpense(title: "Taxi", amount: 18, categoryID: 2)]
  )

  var body: some View {
    List {
      ForEach(book.categories) { category in
        Section {
          ForEach(book.expenses(in: category)) { expense in
            HStack {
              Text(expense.title)
              Spacer()
              Text(expense.amount, format: .currency(code: "USD"))
            }
          }
        } header: {
          Label("\(category.name): \(book.total(in: category), format: .currency(code: "USD"))",
                systemImage: category.icon)
        }
      }
    }
  }
}

#Preview { RelationshipsView() }

// Output: two sections.
//   🍴 Food: $15.50     Coffee $3.50, Lunch $12.00
//   ✈ Travel: $18.00    Taxi $18.00
