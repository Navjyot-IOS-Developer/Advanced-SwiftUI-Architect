import SwiftUI
import SwiftData

@Model
final class ConfigSetting {
  var key: String
  var value: String
  init(key: String, value: String) { self.key = key; self.value = value }
}

@Model
final class ConfigNote {
  var text: String
  init(text: String) { self.text = text }
}

@MainActor
func makeContainer() -> ModelContainer {
  let settings = ModelConfiguration("Settings",                         // saved on disk
                                    schema: Schema([ConfigSetting.self]))
  let scratch = ModelConfiguration("Scratch",                           // lost when the app ends
                                   schema: Schema([ConfigNote.self]),
                                   isStoredInMemoryOnly: true)
  do {
    return try ModelContainer(for: Schema([ConfigSetting.self, ConfigNote.self]),
                              configurations: settings, scratch)
  } catch {
    fatalError("Could not create the container: \(error)")
  }
}

struct PersistenceConfigurationView: View {
  @Environment(\.modelContext) private var context
  @Query private var settings: [ConfigSetting]
  @Query private var notes: [ConfigNote]

  var body: some View {
    VStack(spacing: 14) {
      Text("Saved settings: \(settings.count)")
      Text("Temporary notes: \(notes.count)")

      Button("Add a setting (kept on disk)") {
        context.insert(ConfigSetting(key: "theme", value: "dark"))
      }
      Button("Add a note (memory only)") {
        context.insert(ConfigNote(text: "Scratch"))
      }
    }
    .buttonStyle(.bordered)
    .padding()
  }
}

#Preview {
  PersistenceConfigurationView().modelContainer(makeContainer())
}

// Output: two counters and two buttons. Each tap raises its counter.
// In a real app, close and reopen: the saved settings are still there, the temporary notes are gone.
