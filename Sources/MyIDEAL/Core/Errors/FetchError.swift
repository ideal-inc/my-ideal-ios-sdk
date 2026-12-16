import Foundation

enum FetchError: LocalizedError {
    case unexpectedResponse
    case serverError(method: String, url: String, statusCode: Int, message: String? = nil)
    case noCredentials(type: CredentialsType = .all)
    case noContent
    case invalidPath

    var errorDescription: String? {
        switch self {
        case .unexpectedResponse: "レスポンスが HTTPURLResponse 型に準拠していません。"
        case .serverError: "API との接続に失敗しました。"
        case .noCredentials: "認証情報が存在しません。"
        case .noContent: "コンテンツが存在しません。"
        case .invalidPath: "API のパスに使用できない値が含まれています。"
        }
    }

    var failureReason: String? {
        switch self {
        case let .serverError(method, url, statusCode,
                              message): "method: \(method), url: \(url), statusCode: \(statusCode), message: \(message ?? "nil")"
        case let .noCredentials(type): "type: \(type)"
        default: nil
        }
    }
}

extension FetchError {
    enum CredentialsType: String {
        case all, user, temporaryUser
    }
}
