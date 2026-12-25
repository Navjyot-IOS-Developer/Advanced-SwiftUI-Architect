//
//  BindableView.swift
//  264. Bindable
//
//  Created by Nav on 25/12/26.
//

import SwiftUI
import Combine

@Observable
class profileModel {
  var name = "Nav"
  var isPublic = true
}

struct ProfilEditor: View {
  @Bindable var profile: profileModel

  var body: some View {
    Form {
      TextField("Name", text: $profile.name)
      Toggle("Public profile", isOn: $profile.isPublic)
    }
  }
}
struct BindableView: View {
  @State private var profile = profileModel()

  var body: some View {
    VStack(spacing: 0) {
      ProfilEditor(profile: profile)
        .frame(height: 170)

      Text("\(profile.name) is \(profile.isPublic ? "public" : "private")")
        .font(.headline)
        .padding()
    }
  }
}

#Preview {
    BindableView()
}
