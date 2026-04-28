import Foundation

struct TaskItem: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let description: String
    let emotionalMeaning: String
    let restorationValue: Int
}
