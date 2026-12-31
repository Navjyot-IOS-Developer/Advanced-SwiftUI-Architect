//
//  ModelContainerView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class ContainerNote {
  var text: String
  init(text: String) { self.text = text }
}

// A ready container for PREVIEWS: in memory, filled with sample data
@MainActor
enum PreviewContainer {
  static let shared: ModelContainer = {
    let configuration = ModelConfiguration(isStoredInMemoryOnly: true)    // nothing is written to disk
    do {
      let container = try ModelContainer(for: ContainerNote.self, configurations: configuration)
      container.mainContext.insert(ContainerNote(text: "Sample note one"))
      container.mainContext.insert(ContainerNote(text: "Sample note two"))
      return container
    } catch {
      fatalError("Could not create the preview container: \(error)")   // acceptable in preview code
    }
  }()
}

struct ModelContainerView: View {
  @Query(sort: \ContainerNote.text) private var notes: [ContainerNote]

  var body: some View {
    List(notes) { Text($0.text) }
  }
}

#Preview {
  ModelContainerView().modelContainer(PreviewContainer.shared)  // use our own container
}

// Output: a list with "Sample note one" and "Sample note two" in the preview.
