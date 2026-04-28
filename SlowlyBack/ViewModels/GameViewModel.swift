import SwiftUI
import UIKit

@MainActor
final class GameViewModel: ObservableObject {
    @Published private(set) var progress: GameProgress
    @Published private(set) var emotionNotes: [EmotionNote]
    @Published private(set) var journalEntries: [JournalEntry]
    @Published var lastGentleMessage: String

    let dailyTasks: [TaskItem]
    private let storage: StorageService

    init(storage: StorageService = .shared) {
        let loadedProgress = storage.loadProgress()
        self.storage = storage
        self.progress = loadedProgress
        self.emotionNotes = storage.loadEmotionNotes()
        self.journalEntries = storage.loadJournalEntries()
        self.dailyTasks = TaskLibrary.dailyTasks()
        self.lastGentleMessage = ResponseLibrary.worldMessage(for: loadedProgress.restoration)

        progress.lastOpenedAt = Date()
        persistProgress()
    }

    var restoration: Int {
        progress.restoration
    }

    var restorationFraction: Double {
        Double(restoration) / 100.0
    }

    var currentWorldMessage: String {
        ResponseLibrary.worldMessage(for: restoration)
    }

    func isCompleted(_ task: TaskItem) -> Bool {
        progress.completedTaskIDs.contains(task.id)
    }

    func complete(_ task: TaskItem) {
        guard !isCompleted(task) else { return }
        progress.completedTaskIDs.insert(task.id)
        addRestoration(task.restorationValue)
        lastGentleMessage = ResponseLibrary.completionMessage(for: task)
    }

    func submitEmotion(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let response = ResponseLibrary.emotionResponse(for: trimmed)
        let note = EmotionNote(text: trimmed, response: response)
        emotionNotes.insert(note, at: 0)
        storage.saveEmotionNotes(emotionNotes)
        addRestoration(3)
        lastGentleMessage = response
    }

    func saveJournal(worry: String, helped: String, nextSmallThing: String) {
        let entry = JournalEntry(
            worry: worry.trimmingCharacters(in: .whitespacesAndNewlines),
            helped: helped.trimmingCharacters(in: .whitespacesAndNewlines),
            nextSmallThing: nextSmallThing.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        journalEntries.insert(entry, at: 0)
        storage.saveJournalEntries(journalEntries)
        addRestoration(4)
        lastGentleMessage = "Thank you for listening to yourself today."
    }

    func chooseRestToday() {
        progress.restCount += 1
        addRestoration(5)
        lastGentleMessage = "Rest is not failure. Your world will wait for you."
    }

    func resetProgress() {
        progress = .empty
        storage.resetProgress()
        lastGentleMessage = ResponseLibrary.worldMessage(for: restoration)
        softHaptic()
    }

    func clearJournalEntries() {
        journalEntries = []
        storage.clearJournalEntries()
        lastGentleMessage = "Your journal space is clear."
        softHaptic()
    }

    func clearEmotionNotes() {
        emotionNotes = []
        storage.clearEmotionNotes()
        lastGentleMessage = "The lake is quiet again."
        softHaptic()
    }

    private func addRestoration(_ amount: Int) {
        progress.restoration = min(100, max(0, progress.restoration + amount))
        progress.lastOpenedAt = Date()
        persistProgress()
        softHaptic()
    }

    private func persistProgress() {
        storage.saveProgress(progress)
    }

    private func softHaptic() {
        UIImpactFeedbackGenerator(style: .soft).impactOccurred()
    }
}
