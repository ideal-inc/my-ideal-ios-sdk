import Foundation

enum CommonError: LocalizedError {
    case unexpectedCondition(_ message: String)

    var errorDescription: String? {
        switch self {
        case .unexpectedCondition: "予期しない状態が発生しました。"
        }
    }

    var failureReason: String? {
        switch self {
        case let .unexpectedCondition(message): "message: \(message)"
        }
    }
}
