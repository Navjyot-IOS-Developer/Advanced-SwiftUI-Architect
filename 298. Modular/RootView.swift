//
//  RootView.swift
//  298. Modular
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

// Features/Home/HomeFeatureView.swift
struct HomeFeatureView: View {
  var body: some View {
    NavigationStack { Text("Home feature").navigationTitle("Home") }
  }
}

// Features/Expenses/ExpensesFeatureView.swift
struct ExpensesFeatureView: View {
  var body: some View {
    NavigationStack { Text("Expenses feature").navigationTitle("Expenses") }
  }
}

// Features/Settings/SettingsFeatureView.swift
struct SettingsFeatureView: View {
  var body: some View {
    NavigationStack { Text("Settings feature").navigationTitle("Settings") }
  }
}

// App/RootView.swift: the composition root only ASSEMBLES the features
struct RootView: View {
  var body: some View {
    TabView {
      HomeFeatureView().tabItem { Label("Home", systemImage: "house") }
      ExpensesFeatureView().tabItem { Label("Expenses", systemImage: "creditcard") }
      SettingsFeatureView().tabItem { Label("Settings", systemImage: "gearshape") }
    }
  }
}

#Preview { RootView() }

// Output: a tab bar with Home, Expenses and Settings. Each feature lives in its own folder and file
// and knows nothing about the other two. Only RootView knows all three.
