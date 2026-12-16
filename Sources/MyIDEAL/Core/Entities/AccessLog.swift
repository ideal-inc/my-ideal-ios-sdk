import Foundation

struct AccessLog: Encodable {
    var time: String
    var temporaryUserId: String?
    var userId: String?
    var contentType: ContentType
    var productHandle: String
    var site: String
    var platform: String
    var userProperties: UserProperties
}

extension AccessLog {
    enum ContentType: String, Encodable {
        case error
        case banner
        case sizeRecommend = "size_recommend"
        case sizeRecommendAndCompare = "size_recommend_and_compare"
    }

    struct UserProperties: Encodable {
        var mwcCustomerNo: String?
    }
}

@available(iOS 16.0, *)
protocol AccessLogProtocol {
    static func post(requestBody: AccessLog.Postable, auth: any AuthProtocol) async throws
}

@available(iOS 16.0, *)
extension AccessLog: AccessLogProtocol {
    private static let timeFormatter = ISO8601DateFormatter()

    struct Postable {
        var contentType: ContentType
        var productHandle: String
        var site: String
        var userProperties: UserProperties
    }

    static func post(requestBody: Postable, auth: any AuthProtocol) async throws {
        let time = timeFormatter.string(from: Date())
        async let fetchedTemporaryUser = TemporaryUser.getMe(auth: auth)
        async let fetchedUser = User.getMe(auth: auth)
        let temporaryUserId = try await fetchedTemporaryUser?.id
        let userId: String? = switch try await fetchedUser {
        case let .found(user): user.id
        default: nil
        }

        try await API.fetch(
            method: .post,
            path: "/logging/access",
            requestBody: AccessLog(
                time: time,
                temporaryUserId: temporaryUserId,
                userId: userId,
                contentType: requestBody.contentType,
                productHandle: requestBody.productHandle,
                site: requestBody.site,
                platform: "ios",
                userProperties: requestBody.userProperties
            )
        )
    }
}
