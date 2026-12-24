//
//  BindingWrapperView.swift
//  258. Binding
//
//  Created by Nav on 24/12/26.
//

import SwiftUI

struct VolumeControl: View {
  @Binding var volume: Double                                  // does NOT own the value, only a link to it

  var body: some View {
    HStack {
      Image(systemName: "speaker.fill")
      Slider(value: $volume, in: 0...100)                   // pass the link on to the Slider
    }
  }
}

struct BindingWrapperView: View {
  @State private var volume = 40.0                             // the parent OWNS the value

  var body: some View {
    VStack(spacing: 20) {
      Text("Volume: \(Int(volume))").font(.title2.bold())
      VolumeControl(volume: $volume)                       // $ = create the link
    }
    .padding()
  }
}

#Preview { BindingWrapperView() }

// Output: "Volume: 40" and a slider. Drag the slider (which lives in the CHILD):
// the text in the PARENT changes at the same time. There is only ONE value, and both views share it.
