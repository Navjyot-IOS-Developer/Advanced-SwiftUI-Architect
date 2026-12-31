import SwiftUI

protocol CurrencyService {
  func rate(from: String, to: String) async throws -> Double
}

struct FakeCurrencyService: CurrencyService {                   // for previews and tests: no network
  func rate(from: String, to: String) async throws -> Double {
    try await Task.sleep(for: .milliseconds(500))
    return from == to ? 1 : 83.2
  }
}

struct RateResponse: Decodable { let rate: Double }

struct LiveCurrencyService: CurrencyService {                   // the real one (needs a real API)
  func rate(from: String, to: String) async throws -> Double {
    guard let url = URL(string: "https://api.example.com/rate?from=\(from)&to=\(to)") else {
      throw URLError(.badURL)
    }
    let (data, response) = try await URLSession.shared.data(from: url)
    guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
    return try JSONDecoder().decode(RateResponse.self, from: data).rate
  }
}

@Observable
final class ConverterViewModel {
  private let service: any CurrencyService
  var amount = 100.0
  private(set) var resultText = "Tap Convert"

  init(service: any CurrencyService) { self.service = service }

  func convert() async {
    do {
      let rate = try await service.rate(from: "USD", to: "INR")
      resultText = (amount * rate).formatted(.currency(code: "INR"))
    } catch {
      resultText = "Could not convert: \(error.localizedDescription)"
    }
  }
}

struct ServiceLayerView: View {
  @State private var viewModel = ConverterViewModel(service: FakeCurrencyService())

  var body: some View {
    VStack(spacing: 16) {
      TextField("Amount in USD", value: $viewModel.amount, format: .number)
        .textFieldStyle(.roundedBorder)
        .keyboardType(.decimalPad)
      Button("Convert") { Task { await viewModel.convert() } }
        .buttonStyle(.borderedProminent)
      Text(viewModel.resultText).font(.title2.bold())
    }
    .padding()
  }
}

#Preview { ServiceLayerView() }

// Output: tap Convert: after half a second, "₹8,320.00" (100 x 83.2). To use the internet,
// change FakeCurrencyService() to LiveCurrencyService() in one place. Nothing else changes.
