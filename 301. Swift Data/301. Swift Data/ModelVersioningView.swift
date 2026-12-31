import SwiftUI
import SwiftData

enum SchemaV1: VersionedSchema {                                 // version 1 of the data
  static let versionIdentifier = Schema.Version(1, 0, 0)
  static var models: [any PersistentModel.Type] { [Person.self] }

  @Model
  final class Person {
    var name: String
    init(name: String) { self.name = name }
  }
}

enum SchemaV2: VersionedSchema {                                 // version 2: a new property
  static let versionIdentifier = Schema.Version(2, 0, 0)
  static var models: [any PersistentModel.Type] { [Person.self] }

  @Model
  final class Person {
    var name: String
    var email: String = ""
    init(name: String, email: String = "") { self.name = name; self.email = email }
  }
}

typealias VersionedPerson = SchemaV2.Person                      // the app always uses the NEWEST version

enum PeopleMigrationPlan: SchemaMigrationPlan {
  static var schemas: [any VersionedSchema.Type] { [SchemaV1.self, SchemaV2.self] }   // oldest to newest
  static var stages: [MigrationStage] { [migrateV1toV2] }

  static let migrateV1toV2 = MigrationStage.lightweight(       // automatic: only a new property
    fromVersion: SchemaV1.self,
    toVersion: SchemaV2.self
  )
}

struct ModelVersioningView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \VersionedPerson.name) private var people: [VersionedPerson]

  var body: some View {
    VStack {
      List(people) { person in
        VStack(alignment: .leading) {
          Text(person.name)
          Text(person.email.isEmpty ? "(no email yet)" : person.email).font(.caption).foregroundStyle(.secondary)
        }
      }
      Button("Add a person") {
        context.insert(VersionedPerson(name: "Person \(people.count + 1)", email: "p\(people.count + 1)@mail.com"))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  ModelVersioningView().modelContainer(for: VersionedPerson.self, inMemory: true)
}

// In your App file, connect the plan so old data is migrated when the app starts:
//   let container = try ModelContainer(for: VersionedPerson.self, migrationPlan: PeopleMigrationPlan.self)
//
// A CUSTOM stage runs your own code (for example to split a name into two fields):
//   MigrationStage.custom(fromVersion: SchemaV2.self, toVersion: SchemaV3.self,
//       willMigrate: { context in /* change the data BEFORE the new schema is applied */ },
//       didMigrate:  { context in /* tidy the data AFTER it is applied */ })

// Output: tap Add a person: "Person 1 / p1@mail.com". Users who had version 1 see their people with
// "(no email yet)", because the migration added the new email property with its default value.
