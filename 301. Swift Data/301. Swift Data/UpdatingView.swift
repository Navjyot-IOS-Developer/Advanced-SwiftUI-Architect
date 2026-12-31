//
//  UpdatingView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI
import SwiftData

@Model
final class UpdateHabit {
  var title: String
  var isDone: Bool
  var streak: Int
  init(title: String, isDone: Bool = false, streak: Int = 0) {
    self.title = title; self.isDone = isDone; self.streak = streak
  }
}

struct UpdatingView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \UpdateHabit.title) private var habits: [UpdateHabit]

  var body: some View {
    VStack {
      List {
        ForEach(habits) { habit in
          @Bindable var habit = habit                          // bindings for THIS saved object
          HStack {
            Toggle("Done", isOn: $habit.isDone).labelsHidden()
            TextField("Habit", text: $habit.title)           // typing edits the saved object
            Stepper(value: $habit.streak, in: 0...365) {
              Text("\(habit.streak)")
            }
            .fixedSize()
          }
        }
      }

      Button("Add sample habits") {
        context.insert(UpdateHabit(title: "Read"))
        context.insert(UpdateHabit(title: "Walk", streak: 4))
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  UpdatingView().modelContainer(for: UpdateHabit.self, inMemory: true)
}

// Output: tap Add sample habits: Read (streak 0) and Walk (streak 4).
//   Turn on a switch, rename "Read" to "Read 10 pages", raise a streak with the stepper:
//   each change is saved at once. With a real container, reopen the app: the changes are still there.
