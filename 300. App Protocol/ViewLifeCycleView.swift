//
//  ViewLifeCycleView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct LifecycleChild: View {
  init() { print("1. init") }                                // the struct is created

  var body: some View {
    let _ = print("2. body")                               // the content is calculated
    Text("I am the child")
      .padding()
      .background(Color.blue.opacity(0.2), in: RoundedRectangle(cornerRadius: 10))
      .onAppear { print("3. onAppear") }                // it is on the screen
      .onDisappear { print("4. onDisappear") }          // it left the screen
  }
}

struct ViewLifecycleView: View {
  @State private var showChild = true
  @State private var redraws = 0

  var body: some View {
    VStack(spacing: 20) {
      Toggle("Show the child", isOn: $showChild)
      Button("Redraw the parent (\(redraws))") { redraws += 1 }

      if showChild { LifecycleChild() }
    }
    .padding()
  }
}

#Preview { ViewLifecycleView() }

// Output (console):
//   At the start:               1. init   2. body   3. onAppear
//   Tap "Redraw the parent":    1. init   2. body          <- the struct is rebuilt, but NO onAppear
//   Turn the toggle off:        4. onDisappear
//   Turn it on again:           1. init   2. body   3. onAppear
