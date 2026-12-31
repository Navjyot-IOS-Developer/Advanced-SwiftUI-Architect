//
//  SeparatingLogicView.swift
//  289. Separating UI & Business Logic
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct TipCalculator {                                          // PURE logic: no SwiftUI inside
  var bill: Double
  var tipPercent: Double
  var people: Int

  var tip: Double { bill * tipPercent / 100 }
  var total: Double { bill + tip }
  var perPerson: Double { people > 0 ? total / Double(people) : 0 }
}

// A test could run without any screen:
//   let c = TipCalculator(bill: 100, tipPercent: 10, people: 2)
//   #expect(c.perPerson == 55)         // Swift Testing

struct SeparatingLogicView: View {
  @State private var calculator = TipCalculator(bill: 80, tipPercent: 10, people: 2)

  var body: some View {                                       // the view only SHOWS and EDITS
    Form {
      TextField("Bill", value: $calculator.bill, format: .currency(code: "USD"))
        .keyboardType(.decimalPad)
      Stepper("Tip: \(Int(calculator.tipPercent))%", value: $calculator.tipPercent, in: 0...30, step: 5)
      Stepper("People: \(calculator.people)", value: $calculator.people, in: 1...10)

      LabeledContent("Tip", value: calculator.tip, format: .currency(code: "USD"))
      LabeledContent("Per person", value: calculator.perPerson, format: .currency(code: "USD"))
    }
  }
}

#Preview { SeparatingLogicView() }

// Output: a form with Bill $80.00, Tip 10%, People 2, then Tip $8.00 and Per person $44.00.
//   Change the people to 4: Per person becomes $22.00. All the math lives in TipCalculator.
