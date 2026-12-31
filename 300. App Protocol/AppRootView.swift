//
//  AppRootView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

@Observable
class AppSettings {                                           // app-wide state
  var username = "Nav"
}

// @main                                                      // <- in your real app file, this line is here
struct MyFirstApp: App {                                      // only ONE @main per app
  @State private var settings = AppSettings()               // created once for the whole app

  init() {
    print("App init: set up logging, services, appearance")   // runs once, at launch
  }

  var body: some Scene {
    WindowGroup {
      AppRootView()
        .environment(settings)                        // share it with every screen
    }
  }
}

struct AppRootView: View {
  @Environment(AppSettings.self) private var settings

  var body: some View {
    Text("Hello, \(settings.username)")
      .font(.title.bold())
  }
}

#Preview { AppRootView().environment(AppSettings()) }

// Output: the screen shows "Hello, Nav". In the console at launch: "App init: set up logging, services, appearance".
