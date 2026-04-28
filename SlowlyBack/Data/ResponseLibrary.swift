import Foundation

enum ResponseLibrary {
    static let worldMessages = [
        "这里没有排名，也没有落后。",
        "你今天能回来，就已经很好了。",
        "小小的照顾，也会让世界变亮一点。",
        "休息不是失败，世界会等你。",
        "You do not need to win here. You only need to return."
    ]

    static let completionMessages = [
        "Your world became a little warmer.",
        "Small steps still count.",
        "You did not fall behind. You took care of yourself.",
        "Rest is also part of recovery."
    ]

    static let emotionResponses = [
        "It sounds like you are carrying pressure for too long.",
        "You are not lazy. You may just be exhausted.",
        "This feeling does not define you.",
        "You do not have to solve everything tonight.",
        "It makes sense that you feel this way.",
        "You can let this feeling be here without letting it become your whole sky."
    ]

    static func worldMessage(for progress: Int) -> String {
        switch progress {
        case 0...25:
            return "这里没有排名，也没有落后。"
        case 26...50:
            return "你今天能回来，就已经很好了。"
        case 51...75:
            return "小小的照顾，也会让世界变亮一点。"
        default:
            return "休息不是失败，世界会等你。"
        }
    }

    static func completionMessage(for task: TaskItem) -> String {
        if task.id == "rest-no-blame" {
            return "Rest is also part of recovery."
        }
        let index = abs(task.id.hashValue) % completionMessages.count
        return completionMessages[index]
    }

    static func emotionResponse(for text: String) -> String {
        let normalized = text.lowercased()
        if normalized.contains("tired") || normalized.contains("exhausted") || normalized.contains("累") {
            return "You are not lazy. You may just be exhausted."
        }
        if normalized.contains("job") || normalized.contains("work") || normalized.contains("工作") {
            return "It sounds like you are carrying pressure for too long."
        }
        if normalized.contains("ahead") || normalized.contains("compare") || normalized.contains("别人") {
            return "This feeling does not define you."
        }
        return emotionResponses.randomElement() ?? "It makes sense that you feel this way."
    }
}
