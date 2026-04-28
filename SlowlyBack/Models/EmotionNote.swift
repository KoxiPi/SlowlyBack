import Foundation

struct EmotionNote: Identifiable, Codable, Equatable {
    let id: UUID
    let text: String
    let response: String
    let createdAt: Date

    init(id: UUID = UUID(), text: String, response: String, createdAt: Date = Date()) {
        self.id = id
        self.text = text
        self.response = response
        self.createdAt = createdAt
    }
}
