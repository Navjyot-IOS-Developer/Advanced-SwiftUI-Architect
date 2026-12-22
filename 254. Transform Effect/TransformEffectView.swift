//
//  TransformEffectView.swift
//  254. Transform Effect
//
//  Created by Nav on 22/12/26.
//

import SwiftUI

struct TransformEffectView: View {
  var body: some View {
    VStack(spacing: 40) {
      Text("SALE")
        .font(.title.bold())
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
        .background(Color.red)
        .transformEffect(CGAffineTransform(a: 1, b: 0, c: -0.4, d: 1, tx: 0, ty: 0))   // skew

      Text("Combined")
        .padding()
        .background(Color.blue.opacity(0.3))
        .transformEffect(
          CGAffineTransform(rotationAngle: .pi / 12)          // turn 15 degrees
            .scaledBy(x: 1.2, y: 1.2)                        // then 20 percent bigger
            .translatedBy(x: 10, y: 0)                       // then a little to the right
        )
    }
    .padding(40)
  }
}

#Preview { TransformEffectView() }

// Output: a red "SALE" tag that leans to the right like italic text,
// and a blue label that is turned, enlarged and moved slightly.
