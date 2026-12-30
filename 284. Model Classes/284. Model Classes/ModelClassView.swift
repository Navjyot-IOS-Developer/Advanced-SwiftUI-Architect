//
//  ModelClassView.swift
//  284. Model Classes
//
//  Created by Nav on 30/12/26.
//

import SwiftUI

@Observable
final class UserSession {
  var name = "Guest"
  var isLoggedIn = false

  func logIn(as name: String) {
    self.name = name
    isLoggedIn = true
  }

  func logOut() {
    name = "Guest"
    isLoggedIn = false
  }
}
struct SessionHeader: View {
  let session: UserSession
  var body: some View { Text("Hello, \(session.name)").font(.title2.bold()) }
}

struct SessionButton: View {
  let session: UserSession
  var body: some View {
    Button(session.isLoggedIn ? "Log out" : "Log in a Nav") {
      if session.isLoggedIn { session.logOut() } else { session.logIn(as: "Nav") }
    }
    .buttonStyle(.borderedProminent)
  }
}

struct ModelClassView: View {
  @State private var session = UserSession()

    var body: some View {
      VStack(spacing: 20) {
        SessionHeader(session: session)
        SessionButton(session: session)
      }
    }
}

#Preview {
    ModelClassView()
}
