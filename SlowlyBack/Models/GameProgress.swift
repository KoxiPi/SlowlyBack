import Foundation

struct GameProgress: Codable, Equatable {
    var restoration: Int
    var completedTaskIDs: Set<String>
    var restCount: Int
    var lastOpenedAt: Date

    static var empty: GameProgress {
        GameProgress(
            restoration: 0,
            completedTaskIDs: [],
            restCount: 0,
            lastOpenedAt: Date()
        )
    }
}
