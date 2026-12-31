//
//  OneToOneView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class UserAccount {
  var username: String
  @Relationship(deleteRule: .cascade, inverse: \ProfileCard.account)   // delete the account: delete its profile
  var profile: ProfileCard?
  init(username: String) { self.username = username }
}

@Model
final class ProfileCard {
  var bio: String
  var account: UserAccount?
  init(bio: String) { self.bio = bio }
}

struct OneToOneView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \UserAccount.username) private var accounts: [UserAccount]
  @Query private var profiles: [ProfileCard]

  var body: some View {
    VStack(spacing: 12) {
      Text("Accounts: \(accounts.count)   Profiles: \(profiles.count)").font(.headline)

      List(accounts) { account in
        VStack(alignment: .leading) {
          Text(account.username).font(.headline)
          Text(account.profile?.bio ?? "No profile").font(.caption).foregroundStyle(.secondary)
        }
      }

      HStack {
        Button("Create account + profile") {
          let account = UserAccount(username: "user\(accounts.count + 1)")
          let profile = ProfileCard(bio: "Hello, I am \(account.username)")
          context.insert(account)
          context.insert(profile)
          account.profile = profile                              // link the two (one to one)
        }
        Button("Delete first account", role: .destructive) {
          if let first = accounts.first { context.delete(first) }
        }
      }
      .buttonStyle(.bordered)
    }
    .padding()
  }
}

#Preview {
  OneToOneView().modelContainer(for: [UserAccount.self, ProfileCard.self], inMemory: true)
}

// Output: tap "Create account + profile": "Accounts: 1   Profiles: 1" and "user1 / Hello, I am user1".
//   Tap "Delete first account": both counts go to 0. The profile was deleted too (cascade).
