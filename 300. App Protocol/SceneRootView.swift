//
//  SceneRootView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

struct MainScene: Scene {                                      // your OWN scene, made of a ready-made one
  var body: some Scene {
    WindowGroup {
      SceneRootView()
    }
  }
}

// @main
struct SceneProtocolApp: App {
  var body: some Scene {
    MainScene()                                            // use it like any other scene
  }
}

struct SceneRootView: View {
  var body: some View {
    Label("I live inside MainScene", systemImage: "macwindow")
      .font(.headline)
  }
}

#Preview { SceneRootView() }

// Output: a label "I live inside MainScene" in the middle of the screen.
// MainScene is only a named wrapper. It does exactly what a plain WindowGroup does.
