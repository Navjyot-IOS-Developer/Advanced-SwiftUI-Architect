//
//  InsertingView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class InsertContact {
  var name: String
  var phone: String
  init(name: String, phone: String) { self.name = name; self.phone = phone }
}

struct InsertingView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \InsertContact.name) private var contacts: [InsertContact]

  @State private var name = ""
  @State private var phone = ""

  private var canSave: Bool {                                      // the rule for the Save button
    !name.trimmingCharacters(in: .whitespaces).isEmpty
  }

  var body: some View {
    Form {
      Section("New contact") {
        TextField("Name", text: $name)
        TextField("Phone", text: $phone).keyboardType(.phonePad)
        Button("Save") { save() }.disabled(!canSave)
      }

      Section("Saved (\(contacts.count))") {
        ForEach(contacts) { contact in
          VStack(alignment: .leading) {
            Text(contact.name).font(.headline)
            Text(contact.phone).font(.caption).foregroundStyle(.secondary)
          }
        }
      }
    }
  }

  private func save() {
    let contact = InsertContact(name: name.trimmingCharacters(in: .whitespaces), phone: phone)
    context.insert(contact)                                          // the ONE line that saves it
    name = ""
    phone = ""
  }
}

#Preview {
  InsertingView().modelContainer(for: InsertContact.self, inMemory: true)
}

// Output: a form. [Save] is greyed out until a name is typed. Type "Priya" and "98765", tap Save:
// the fields clear and "Saved (1)" shows Priya with her number. Add "Amit": the list is sorted A to Z.
