import Foundation

enum TaskLibrary {
    static let tasks: [TaskItem] = [
        TaskItem(
            id: "outside-5",
            title: "Go outside for 5 minutes.",
            description: "Step into air and light without needing to do anything impressive.",
            emotionalMeaning: "A small return to the world outside your thoughts.",
            restorationValue: 7
        ),
        TaskItem(
            id: "write-worry",
            title: "Write down one thing that is worrying you.",
            description: "Put one heavy thought somewhere outside your body.",
            emotionalMeaning: "Naming pressure can make it less endless.",
            restorationValue: 6
        ),
        TaskItem(
            id: "desk-corner",
            title: "Clean one small part of your desk.",
            description: "Choose only a tiny area. Leave the rest for another day.",
            emotionalMeaning: "Care can be small and still be real.",
            restorationValue: 6
        ),
        TaskItem(
            id: "water",
            title: "Drink a glass of water.",
            description: "No ceremony. Just give your body one simple kindness.",
            emotionalMeaning: "Your body is part of the world you are restoring.",
            restorationValue: 5
        ),
        TaskItem(
            id: "three-breaths",
            title: "Take three deep breaths.",
            description: "Let the exhale be longer than the inhale if it feels okay.",
            emotionalMeaning: "A brief pause can soften the edge of the moment.",
            restorationValue: 5
        ),
        TaskItem(
            id: "no-compare",
            title: "Do not compare yourself with others for 10 minutes.",
            description: "Gently step away from measuring your life against someone else's.",
            emotionalMeaning: "You are allowed to exist without being ranked.",
            restorationValue: 8
        ),
        TaskItem(
            id: "sincere-message",
            title: "Send one sincere message to someone.",
            description: "A small hello counts. It does not need to become a long conversation.",
            emotionalMeaning: "Connection can be quiet and still matter.",
            restorationValue: 7
        ),
        TaskItem(
            id: "rest-no-blame",
            title: "Rest without blaming yourself.",
            description: "Let rest be rest, even if your mind tries to turn it into a problem.",
            emotionalMeaning: "Rest is also part of recovery.",
            restorationValue: 8
        )
    ]

    static func dailyTasks(for date: Date = Date()) -> [TaskItem] {
        let calendar = Calendar.current
        let day = calendar.ordinality(of: .day, in: .era, for: date) ?? 1
        let count = 1 + (day % 3)
        return (0..<count).map { index in
            tasks[(day + index * 3) % tasks.count]
        }
    }
}
