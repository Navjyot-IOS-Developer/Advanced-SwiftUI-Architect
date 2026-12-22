//
//  BlurView.swift
//  253. Blur
//
//  Created by Nav on 22/12/26.
//

import SwiftUI

struct BlurView: View {
  @State private var isLocked = true

  var body: some View {
    VStack(spacing: 24) {
      HStack(spacing: 16) {
        Text("Sharp").font(.title2.bold())
        Text("Blur 2").font(.title2.bold()).blur(radius: 2)
        Text("Blur 6").font(.title2.bold()).blur(radius: 6)
      }

      // A premium content teaser: the secret is blurred until unlocked
      VStack(spacing: 8) {
        Text("Secret code: 4821")
          .font(.title3.bold())
          .blur(radius: isLocked ? 8 : 0)                     // blur on or off
          .animation(.easeInOut, value: isLocked)
        Toggle("Locked", isOn: $isLocked)
      }
      .padding()
      .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
    }
    .padding()
  }
}

#Preview { BlurView() }

// Output: three words: crisp, slightly blurry, very blurry.
//   "Secret code: 4821" is unreadable while Locked is ON. Turn it OFF: the text sharpens smoothly.
