//
//  Expense.swift
//  292. View Layer
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct ExpenseDisplay: Identifiable {                           // a ready-to-show version of the data
  let id = UUID()
  let title: String
  let amountText: String                                      // already formatted: "$18.00"
  let isLarge: Bool
}

struct ExpenseRowView: View {                                   // a small, dumb view
  let item: ExpenseDisplay

  var body: some View {
    HStack {
      Text(item.title)
      Spacer()
      Text(item.amountText)
        .bold()
        .foregroundStyle(item.isLarge ? Color.red : Color.primary)
    }
  }
}

struct SummaryHeaderView: View {
  let totalText: String

  var body: some View {
    VStack(spacing: 2) {
      Text("Total").font(.caption).foregroundStyle(.secondary)
      Text(totalText).font(.largeTitle.bold())
    }
    .frame(maxWidth: .infinity)
    .padding()
  }
}

struct ExpenseListScreen: View {                                // the screen: composes the small views
  let items: [ExpenseDisplay]
  let totalText: String
  var onDelete: (IndexSet) -> Void                            // reports what the user did

  var body: some View {
    List {
      SummaryHeaderView(totalText: totalText)
      ForEach(items) { ExpenseRowView(item: $0) }
        .onDelete(perform: onDelete)
    }
  }
}

#Preview {                                                      // easy to preview: no network, no model
  ExpenseListScreen(
    items: [ExpenseDisplay(title: "Coffee", amountText: "$3.50", isLarge: false),
            ExpenseDisplay(title: "Laptop bag", amountText: "$120.00", isLarge: true)],
    totalText: "$123.50",
    onDelete: { _ in }
  )
}

// Output: a big "$123.50" under "Total", then Coffee $3.50 and Laptop bag $120.00 (in red).
// The view does not know where the numbers come from. It could come from a test or a server.
