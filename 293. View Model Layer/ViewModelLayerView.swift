//
//  ViewModelLayerView.swift
//  293. View Model Layer
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct VMExpense: Identifiable {
  let id = UUID()
  var title: String
  var amount: Double
}

@Observable
final class ExpenseListViewModel {
  private(set) var expenses: [VMExpense] = []                 // state the view can read
  private(set) var isLoading = false
  var searchText = ""                                         // state the view can edit

  var filtered: [VMExpense] {                                 // calculated for the screen
    searchText.isEmpty ? expenses
    : expenses.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
  }

  var totalText: String {                                     // formatting is the ViewModel's job
    filtered.reduce(0) { $0 + $1.amount }.formatted(.currency(code: "USD"))
  }

  func load() async {                                         // an action
    isLoading = true
    try? await Task.sleep(for: .seconds(1))                 // pretend to load from a server
    expenses = [VMExpense(title: "Coffee", amount: 3.5),
                VMExpense(title: "Taxi", amount: 18),
                VMExpense(title: "Lunch", amount: 12)]
    isLoading = false
  }

  func delete(_ expense: VMExpense) {                         // another action
    expenses.removeAll { $0.id == expense.id }
  }
}

struct ViewModelLayerView: View {
  @State private var viewModel = ExpenseListViewModel()       // the view owns its ViewModel

  var body: some View {
    NavigationStack {
      List(viewModel.filtered) { expense in
        HStack {
          Text(expense.title)
          Spacer()
          Text(expense.amount, format: .currency(code: "USD"))
        }
        .swipeActions { Button("Delete", role: .destructive) { viewModel.delete(expense) } }
      }
      .overlay { if viewModel.isLoading { ProgressView("Loading...") } }
      .navigationTitle("Total \(viewModel.totalText)")
      .searchable(text: $viewModel.searchText)
      .task { await viewModel.load() }                    // start loading when the screen appears
    }
  }
}

#Preview { ViewModelLayerView() }

// Output: a spinner "Loading..." for one second, then Coffee, Taxi and Lunch with the title "Total $33.50".
//   Search "ta": only Taxi remains and the title changes to "Total $18.00". Swipe a row to delete it.
