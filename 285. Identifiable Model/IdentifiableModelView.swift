//
//  IdentifiableModelView.swift
//  285. Identifiable Model
//
//  Created by Nav on 30/12/26.
//

import SwiftUI

struct ServerProduct: Identifiable {
  let id: Int                                                // given by the server
  let name: String
}

struct Country: Identifiable {
  let code: String                                           // "IN", "US", "JP": unique by nature
  let name: String
  var id: String { code }                                    // the id is calculated from the code
}

struct IdentifiableModelView: View {
  private let products = [ServerProduct(id: 101, name: "Headphones"),
                          ServerProduct(id: 102, name: "Backpack")]
  private let countries = [Country(code: "IN", name: "India"),
                           Country(code: "US", name: "United States")]

  var body: some View {
    List {
      Section("Products (server ids)") {
        ForEach(products) { Text($0.name) }                // no id: parameter needed
      }
      Section("Countries (natural ids)") {
        ForEach(countries) { Text("\($0.code)  \($0.name)") }
      }
    }
  }
}

#Preview { IdentifiableModelView() }

// Output: two sections: Headphones, Backpack, and IN India, US United States.
