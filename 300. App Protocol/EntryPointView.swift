//
//  EntryPointView.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {            // the old-style entry point, as a helper
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
    print("AppDelegate: the app finished launching")        // good place for libraries that need it
    return true
  }
}

// @main
struct EntryPointApp: App {
  @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate    // connect the AppDelegate

  init() { print("App init") }

  var body: some Scene {
    WindowGroup { EntryPointView() }
  }
}

struct EntryPointView: View {
  init() { print("View init") }

  var body: some View {
    Text("Check the console")
      .onAppear { print("View onAppear") }
  }
}

#Preview { EntryPointView() }

// Output (console, at launch, in this order for the view): "View init" then "View onAppear".
// You also see "App init" and "AppDelegate: the app finished launching". The exact order of those two can
// differ between iOS versions, so never depend on it.
