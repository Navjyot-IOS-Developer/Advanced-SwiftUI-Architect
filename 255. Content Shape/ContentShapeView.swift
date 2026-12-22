//
//  ContentShapeView.swift
//  255. Content Shape
//
//  Created by Nav on 22/12/26.
//

import SwiftUI

struct ContentShapeView: View {
  @State private var taps1 = 0
  @State private var taps2 = 0

  var body: some View {
    VStack(spacing: 24) {

      HStack {                                                  // 1. only the text and icon react
        Text("Row without contentShape")
        Spacer()
        Image(systemName: "chevron.right")
      }
      .padding()
      .border(Color.gray)
      .onTapGesture { taps1 += 1 }
      Text("Taps: \(taps1)  (tap the empty middle: nothing happens)")
        .font(.footnote)

      HStack {                                                  // 2. the WHOLE row reacts
        Text("Row with contentShape")
        Spacer()
        Image(systemName: "chevron.right")
      }
      .padding()
      .border(Color.gray)
      .contentShape(Rectangle())                                // the hit area is the full rectangle
      .onTapGesture { taps2 += 1 }
      Text("Taps: \(taps2)  (tap anywhere in the row)")
        .font(.footnote)
    }
    .padding()
  }
}

#Preview { ContentShapeView() }

// Output: two bordered rows.
//   Tap the text or the arrow of the first row: Taps goes up. Tap the empty gap: nothing.
//   In the second row, tapping ANYWHERE inside the border raises the count.
