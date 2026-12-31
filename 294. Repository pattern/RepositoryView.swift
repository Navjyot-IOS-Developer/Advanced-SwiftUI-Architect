import SwiftUI

struct RepoExpense: Identifiable {
  let id = UUID()
  var title: String
  var amount: Double
}

protocol ExpenseRepository {                                    // WHAT the app needs, not HOW
  func fetchAll() async throws -> [RepoExpense]
  func add(_ expense: RepoExpense) async throws
  func delete(id: UUID) async throws
}

final class InMemoryExpenseRepository: ExpenseRepository {      // one implementation: memory
  private var storage = [RepoExpense(title: "Coffee", amount: 3.5)]

  func fetchAll() async throws -> [RepoExpense] {
    try await Task.sleep(for: .milliseconds(300))           // pretend it takes time
    return storage
  }
  func add(_ expense: RepoExpense) async throws { storage.append(expense) }
  func delete(id: UUID) async throws { storage.removeAll { $0.id == id } }
}
// Later you add SwiftDataExpenseRepository or APIExpenseRepository. Nothing else changes.

@Observable
final class RepoViewModel {
  private let repository: any ExpenseRepository               // depends on the PROTOCOL
  private(set) var expenses: [RepoExpense] = []

  init(repository: any ExpenseRepository) { self.repository = repository }

  func load() async { expenses = (try? await repository.fetchAll()) ?? [] }

  func addTaxi() async {
    try? await repository.add(RepoExpense(title: "Taxi", amount: 18))
    await load()
  }
}

struct RepositoryView: View {
  @State private var viewModel = RepoViewModel(repository: InMemoryExpenseRepository())

  var body: some View {
    VStack {
      List(viewModel.expenses) { expense in
        HStack { Text(expense.title); Spacer(); Text(expense.amount, format: .currency(code: "USD")) }
      }
      Button("Add Taxi") { Task { await viewModel.addTaxi() } }
        .buttonStyle(.borderedProminent)
        .padding()
    }
    .task { await viewModel.load() }
  }
}

#Preview { RepositoryView() }

// Output: a list with "Coffee $3.50". Tap Add Taxi: "Taxi $18.00" appears below it.
// The ViewModel never knew the data lived in memory.
