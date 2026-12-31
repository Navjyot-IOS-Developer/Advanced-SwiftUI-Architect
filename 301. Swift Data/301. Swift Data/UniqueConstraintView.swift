//
//  UniqueConstraintView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class UniqueMember {
  @Attribute(.unique) var email: String                        // no two members with the same email
  var name: String

  init(email: String, name: String) {
    self.email = email
    self.name = name
  }
}

struct UniqueConstraintView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \UniqueMember.name) private var members: [UniqueMember]

  var body: some View {
    VStack(spacing: 14) {
      Text("Members in the store: \(members.count)").font(.headline)

      List(members) { member in
        VStack(alignment: .leading) {
          Text(member.name)
          Text(member.email).font(.caption).foregroundStyle(.secondary)
        }
      }

      Button("Insert Nav (nav@mail.com)") {
        context.insert(UniqueMember(email: "nav@mail.com", name: "Nav"))
      }
      Button("Insert Navjot with the SAME email") {
        context.insert(UniqueMember(email: "nav@mail.com", name: "Navjot"))
      }
      Button("Insert Priya (priya@mail.com)") {
        context.insert(UniqueMember(email: "priya@mail.com", name: "Priya"))
      }
    }
    .buttonStyle(.bordered)
    .padding()
  }
}

#Preview {
  UniqueConstraintView().modelContainer(for: UniqueMember.self, inMemory: true)
}

// Output: tap Insert Nav: "Members in the store: 1" with Nav.
//   Tap "Insert Navjot with the SAME email": still 1 member, but the name is now "Navjot" (an update, not a duplicate).
//   Tap Insert Priya: 2 members.
