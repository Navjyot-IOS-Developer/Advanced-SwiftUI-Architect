//
//  CleanCodeView.swift
//  299. Clean Code Principles
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

// ---- MESSY: cryptic names, magic numbers, deep nesting ----
struct MessyBadge: View {
  var p: Double
  var s: Bool
  var body: some View {
    HStack {
      if s {
        if p > 0 {
          Text("$" + String(p)).font(.system(size: 17, weight: .bold)).padding(8)
            .background(Color(red: 0.9, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(12)
        }
      }
    }
  }
}

// ---- CLEAN: named constants, clear names, one condition, one job ----
private enum BadgeStyle {
  static let cornerRadius: CGFloat = 12
  static let padding: CGFloat = 8
  static let color = Color.red
}

struct CleanPriceBadge: View {
  let price: Double
  let isOnSale: Bool

  private var shouldShow: Bool { isOnSale && price > 0 }          // the rule has a name

  var body: some View {
    if shouldShow {
      Text(price, format: .currency(code: "USD"))
        .font(.headline)
        .foregroundStyle(.white)
        .padding(BadgeStyle.padding)
        .background(BadgeStyle.color, in: RoundedRectangle(cornerRadius: BadgeStyle.cornerRadius))
    }
  }
}

struct CleanCodeView: View {
  var body: some View {
    VStack(spacing: 20) {
      MessyBadge(p: 19.99, s: true)
      CleanPriceBadge(price: 19.99, isOnSale: true)
      CleanPriceBadge(price: 0, isOnSale: true)                 // shows nothing, by the rule
    }
  }
}

#Preview { CleanCodeView() }

// Output: two red badges that look almost the same: "$19.99" (messy) and "$19.99" (clean).
// The third shows nothing. Only the clean one tells you WHAT it does and WHY.
// Change the corner radius once in BadgeStyle, and every badge in the app follows.
