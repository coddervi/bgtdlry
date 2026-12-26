import Foundation

struct Lesson: Identifiable {
    let id = UUID()
    let day: Int
    let number: Int
    let start: String
    let end: String
    let subject: String
    let room: String
    let teacher: String
}
struct Homework: Identifiable {
    let id = UUID()
    let subject: String
    let title: String
    let due: Date
}
struct Grade: Identifiable {
    let id = UUID()
    let subject: String
    let value: Int
    let detail: String
}
