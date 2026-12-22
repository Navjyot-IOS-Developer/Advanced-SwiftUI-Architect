//
//  OverlayModifierView.swift
//  252. Overlay
//
//  Created by Nav on 22/12/26.
//

import SwiftUI

struct OverlayModifierView: View {
  var body: some View {
    HStack(spacing: 30) {
      RoundedRectangle(cornerRadius: 16)
        .fill(Color.blue.opacity(0.3))
        .frame(width: 100, height: 100)
        .overlay(alignment: .topTrailing) {                     // a badge in the corner
          Text("3")
            .font(.caption.bold())
            .foregroundStyle(.white)
            .padding(6)
            .background(Color.red, in: Circle())
            .offset(x: 8, y: -8)
        }

      Circle()
        .fill(Color.orange.opacity(0.3))
        .frame(width: 100, height: 100)
        .overlay {                                              // centered by default
          Circle().stroke(Color.orange, lineWidth: 4)         // a border from a stroked shape
        }
        .overlay(Text("Hi").font(.title.bold()))                // and a label
    }
    .padding()
  }
}

#Preview { OverlayModifierView() }

// Output: a blue rounded square with a red "3" badge in the top right corner,
// and an orange circle with an orange ring and the word "Hi" in the middle.
