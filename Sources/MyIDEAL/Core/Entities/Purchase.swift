import Foundation

struct Purchase: Encodable {
    var site: String
    var orderId: String
    var platform: String
}

@available(iOS 16.0, *)
protocol PurchaseProtocol {
    static func post(requestBody: Purchase.Postable, auth: any AuthProtocol) async throws
}

@available(iOS 16.0, *)
extension Purchase: PurchaseProtocol {
    struct Postable {
        var site: String
        var orderId: String
    }

    static func post(requestBody: Postable, auth: any AuthProtocol) async throws {
        // NOTE: MyIDEALView が埋め込まれていない商品の購入でも実行されうるため、
        // 認証情報がない場合は何もしない
        guard let credential = try await Credential.resolve(auth: auth) else { return }

        try await API.fetch(
            method: .post,
            path: credential.path("/purchase"),
            accessToken: credential.accessToken,
            requestBody: Purchase(site: requestBody.site, orderId: requestBody.orderId, platform: "ios")
        )
    }
}
