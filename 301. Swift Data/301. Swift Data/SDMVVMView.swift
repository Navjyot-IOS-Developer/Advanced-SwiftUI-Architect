import SwiftUI
import SwiftData

@Model
final class MVVMExpense {
  var title: String
  var amount: Double
  var date: Date
  init(title: String, amount: Double, date: Date = .now) {
    self.title = title; self.amount = amount; self.date = date
  }
}

@Observable
final class SDExpenseViewModel {
  private let context: ModelContext                              // received from outside
  var title = ""
  var amountText = ""

  init(context: ModelContext) { self.context = context }

  var canAdd: Bool {                                             // form rule
    !title.trimmingCharacters(in: .whitespaces).isEmpty && Double(amountText) != nil
  }

  func add() {                                                   // WRITE: insert
    guard let amount = Double(amountText), canAdd else { return }
    context.insert(MVVMExpense(title: title.trimmingCharacters(in: .whitespaces), amount: amount))
    title = ""
    amountText = ""
  }

  func delete(_ expense: MVVMExpense) {                          // WRITE: delete
    context.delete(expense)
  }

  func totalText(for expenses: [MVVMExpense]) -> String {        // formatting for the screen
    expenses.reduce(0) { $0 + $1.amount }.formatted(.currency(code: "USD"))
  }
}

struct SDMVVMScreen: View {
  @Query(sort: \MVVMExpense.date, order: .reverse) private var expenses: [MVVMExpense]   // READ stays in the view
  @State private var viewModel: SDExpenseViewModel

  init(context: ModelContext) {
    _viewModel = State(initialValue: SDExpenseViewModel(context: context))
  }

  var body: some View {
    NavigationStack {
      Form {
        Section("New expense") {
          TextField("Title", text: $viewModel.title)
          TextField("Amount", text: $viewModel.amountText).keyboardType(.decimalPad)
          Button("Add") { viewModel.add() }.disabled(!viewModel.canAdd)
        }
        Section("Total \(viewModel.totalText(for: expenses))") {
          ForEach(expenses) { expense in
            HStack { Text(expense.title); Spacer(); Text(expense.amount, format: .currency(code: "USD")) }
              .swipeActions { Button("Delete", role: .destructive) { viewModel.delete(expense) } }
          }
        }
      }
      .navigationTitle("Expenses")
    }
  }
}

struct SDMVVMView: View {
  @Environment(\.modelContext) private var context               // the context comes from the environment

  var body: some View {
    SDMVVMScreen(context: context)                             // and is handed to the ViewModel
  }
}

#Preview {
  SDMVVMView().modelContainer(for: MVVMExpense.self, inMemory: true)
}

// Output: a form. [Add] is greyed out until you type a title and a valid amount. Add "Coffee" 3.5 and "Taxi" 18:
// both appear (newest first) and the header says "Total $21.50". Swipe a row to delete it.
