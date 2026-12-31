import SwiftUI
import SwiftData

enum ExpensePriority: String, Codable, CaseIterable {           // a Codable enum can be saved
  case low, medium, high
}

@Model
final class ModelDemoExpense {
  var title: String
  var amount: Double
  var date: Date
  var priority: ExpensePriority
  var tags: [String]                                          // an array of simple values
  @Attribute(.externalStorage) var receipt: Data?             // large data goes to a separate file
  @Transient var isSelected = false                           // NOT saved

  var isLarge: Bool { amount >= 100 }                         // computed: not saved

  init(title: String, amount: Double, priority: ExpensePriority = .medium, tags: [String] = []) {
    self.title = title
    self.amount = amount
    self.date = .now
    self.priority = priority
    self.tags = tags
  }
}

struct ModelMacroView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \ModelDemoExpense.date) private var expenses: [ModelDemoExpense]

  var body: some View {
    VStack {
      List(expenses) { expense in
        HStack {
          Text(expense.title)
          Text(expense.priority.rawValue).font(.caption).foregroundStyle(.secondary)
          Spacer()
          Text(expense.amount, format: .currency(code: "USD"))
            .foregroundStyle(expense.isLarge ? Color.red : Color.primary)   // uses the computed property
        }
      }
      Button("Add sample") {
        context.insert(ModelDemoExpense(title: "Laptop bag", amount: 120, priority: .high, tags: ["work"]))
        context.insert(ModelDemoExpense(title: "Coffee", amount: 3.5, priority: .low))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  ModelMacroView().modelContainer(for: ModelDemoExpense.self, inMemory: true)
}

// Output: tap Add sample: "Laptop bag high $120.00" (in red, because the computed isLarge is true)
// and "Coffee low $3.50". isSelected and isLarge are never written to the database.
