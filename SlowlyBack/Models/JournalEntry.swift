import Foundation

struct JournalEntry: Identifiable, Codable, Equatable {
    let id: UUID
    let worry: String
    let helped: String
    let nextSmallThing: String
    let createdAt: Date

    init(
        id: UUID = UUID(),
        worry: String,
        helped: String,
        nextSmallThing: String,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.worry = worry
        self.helped = helped
        self.nextSmallThing = nextSmallThing
        self.createdAt = createdAt
    }
}
