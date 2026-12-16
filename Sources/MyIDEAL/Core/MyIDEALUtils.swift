import Foundation

@available(iOS 16.0, *)
public enum MyIDEALUtils {
    private static var _settings: Settings? = if let site = Plist.shared.site,
                                                 let isTest = Plist.shared.isTest {
        Settings(site: site, isTest: isTest)
    } else {
        nil
    }

    static var settings: Settings {
        guard let _settings else {
            // NOTE: 導入先依存のエラーなので、回復不可能で良い。
            // swiftlint:disable:next unrecoverable_error
            preconditionFailure("セットアップが正しく行われていません。MyIDEAL.plist を作成するか、MyIDEALUtils.setup() を実行してください。")
        }
        return _settings
    }

    struct Settings {
        var site: String
        var isTest: Bool
    }

    /// my IDEAL SDK をセットアップする関数。 MyIDEAL.plist を作成する場合は不要。
    /// - Parameters:
    ///   - site: SDK の導入サイトを識別するための文字列。IDEAL と事前に取り決めた値を使用してください。
    ///   - isTest: 環境を識別するための真偽値。
    public static func setup(site: String, isTest: Bool) {
        _settings = Settings(site: site, isTest: isTest)
    }

    // NOTE: UIHostingController 経由で呼び出されたビューは Hosting view でラップされるため、
    // MyIDEALView が EmptyView を返したとしても導入先のレイアウトに影響を与えてしまう。
    // よって、商品がレコメンドの対象かどうかを確認する関数を MyIDEALView と切り離して提供している。

    /// 商品がレコメンドの対象かどうかを判定する関数。
    /// - Parameters:
    ///   - handle: 商品をユニークに特定するためのキー。
    public static func isRecommendable(handle: String) async throws -> Bool {
        let result = try await Product.get(handle: handle)
        switch result {
        case .notFound: return false
        case let .found(product): return product.allowedContents.contains(.sizeRecommend)
        }
    }

    /// 商品の購入を計測する関数。
    /// - Parameters:
    ///   - orderId: 購入処理の ID。
    ///   - userId: ログインユーザーを表す ID。
    public static func trackPurchase(orderId: String, userId: String? = nil) async throws {
        let auth = Auth.shared
        if let userId {
            async let temporaryUser = TemporaryUser.getMe(auth: auth)
            async let user = User.getMe(auth: auth)

            // NOTE: IDEAL の仮アカウントが EC のアカウントと未接続の場合は、接続する
            if let temporaryUser = try await temporaryUser, temporaryUser.mwcCustomerNo != userId {
                try await TemporaryUser.linkMe(requestBody: TemporaryUser.Linkable(id: userId), auth: auth)
            }

            // NOTE: IDEAL のアカウントが EC のアカウントと未接続の場合は、接続する
            else if let user = try await user, case let .found(user) = user, user.mwcCustomerNo != userId {
                try await User.linkMe(requestBody: User.Linkable(id: userId), auth: auth)
            }
        }

        try await Purchase.post(requestBody: .init(site: settings.site, orderId: orderId), auth: auth)
    }
}
