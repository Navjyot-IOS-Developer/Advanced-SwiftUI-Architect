//
//  ManyToManyView.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//
import SwiftUI
import SwiftData

@Model
final class Student {
  var name: String
  @Relationship(inverse: \Course.students)                        // one side declares the inverse
  var courses: [Course] = []
  init(name: String) { self.name = name }
}

@Model
final class Course {
  var title: String
  var students: [Student] = []
  init(title: String) { self.title = title }
}

struct ManyToManyView: View {
  @Environment(\.modelContext) private var context
  @Query(sort: \Student.name) private var students: [Student]
  @Query(sort: \Course.title) private var courses: [Course]

  var body: some View {
    VStack {
      List {
        ForEach(students) { student in
          Section("\(student.name): \(student.courses.count) course(s)") {
            ForEach(courses) { course in
              Toggle(course.title, isOn: Binding(
                get: { student.courses.contains(course) },
                set: { isOn in
                  if isOn { student.courses.append(course) }
                  else { student.courses.removeAll { $0 == course } }
                }
              ))
            }
          }
        }
      }

      Button("Add sample data") {
        ["Priya", "Rahul"].forEach { context.insert(Student(name: $0)) }
        ["Swift", "SwiftUI", "Design"].forEach { context.insert(Course(title: $0)) }
      }
      .buttonStyle(.borderedProminent)
      .padding()
    }
  }
}

#Preview {
  ManyToManyView().modelContainer(for: [Student.self, Course.self], inMemory: true)
}

// Output: tap Add sample data: two students, each with switches for Swift, SwiftUI and Design.
//   Turn on Swift and SwiftUI for Priya: "Priya: 2 course(s)". Turn on Swift for Rahul too:
//   the Swift course now has TWO students (Priya and Rahul), and each student has their own courses.
