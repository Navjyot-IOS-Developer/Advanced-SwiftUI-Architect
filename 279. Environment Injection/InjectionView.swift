//
//  InjectionView.swift
//  279. Environment Injection
//
//  Created by Nav on 28/12/26.
//

import SwiftUI

protocol QuoteService {                                          // what the view needs
  func quote() -> String
}

struct LiveQuoteService: QuoteService {                          // the real version
  func quote() -> String { "Live: Stay hungry, stay foolish." }
}

struct MockQuoteService: QuoteService {                          // a fake, for previews and tests
  func quote() -> String { "Mock: A short test quote." }
}

private struct QuoteServiceKey: EnvironmentKey {
  static let defaultValue: any QuoteService = LiveQuoteService()   // used when nothing is injected
}

extension EnvironmentValues {
  var quoteService: any QuoteService {
    get { self[QuoteServiceKey.self] }
    set { self[QuoteServiceKey.self] = newValue }
  }
}
// Xcode 16 shortcut: extension EnvironmentValues { @Entry var quoteService: any QuoteService = LiveQuoteService() }

struct InjectionView: View {
  @Environment(\.quoteService) private var service              // the view does not know which one it gets

  var body: some View {
    Text(service.quote())
      .font(.title3)
      .padding()
  }
}

#Preview("Live") { InjectionView() }                              // uses the default (live) service
#Preview("Mock") { InjectionView().environment(\.quoteService, MockQuoteService()) }   // injects the fake

// Output: the Live preview shows "Live: Stay hungry, stay foolish.".
//         The Mock preview shows "Mock: A short test quote.". The view code is exactly the same.
