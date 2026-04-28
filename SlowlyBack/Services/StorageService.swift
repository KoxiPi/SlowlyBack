import Foundation

final class StorageService {
    static let shared = StorageService()

    private let defaults = UserDefaults.standard
    private let progressKey = "slowlyBack.progress"
    private let emotionsKey = "slowlyBack.emotions"
    private let journalKey = "slowlyBack.journal"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    private init() {
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
    }

    func loadProgress() -> GameProgress {
        load(GameProgress.self, forKey: progressKey) ?? .empty
    }

    func saveProgress(_ progress: GameProgress) {
        save(progress, forKey: progressKey)
    }

    func loadEmotionNotes() -> [EmotionNote] {
        load([EmotionNote].self, forKey: emotionsKey) ?? []
    }

    func saveEmotionNotes(_ notes: [EmotionNote]) {
        save(notes, forKey: emotionsKey)
    }

    func loadJournalEntries() -> [JournalEntry] {
        load([JournalEntry].self, forKey: journalKey) ?? []
    }

    func saveJournalEntries(_ entries: [JournalEntry]) {
        save(entries, forKey: journalKey)
    }

    func resetProgress() {
        defaults.removeObject(forKey: progressKey)
    }

    func clearEmotionNotes() {
        defaults.removeObject(forKey: emotionsKey)
    }

    func clearJournalEntries() {
        defaults.removeObject(forKey: journalKey)
    }

    private func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? decoder.decode(type, from: data)
    }

    private func save<T: Encodable>(_ value: T, forKey key: String) {
        guard let data = try? encoder.encode(value) else { return }
        defaults.set(data, forKey: key)
    }
}
