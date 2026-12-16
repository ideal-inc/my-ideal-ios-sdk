import SwiftUI

@available(iOS 16.0, *)
private struct ECParams: Equatable {
    var handle: String
    var userId: String?
}

/// バナーもしくはレコメンド UI を表示する View。
@available(iOS 16.0, *)
public struct MyIDEALView: View {
    var handle: String
    // var jwt: String? NOTE: API が未対応
    var userId: String?
    var onError: OnError

    @StateObject private var ec: EC
    @StateObject private var errorHandler: ErrorHandler
    @StateObject private var account: Account
    @StateObject private var registrationSheet: RegistrationSheet
    @StateObject private var myPageSheet: MyPageSheet

    /// MyIDEALView のコンストラクタ。
    /// - Parameters:
    ///   - handle: 商品をユニークに特定するためのキー。
    ///   - userId: ログインユーザーを表す ID。
    ///   - onError: エラー発生時に実行するコールバック関数。
    public init(
        handle: String,
        userId: String? = nil,
        onError: @escaping OnError = { _ in }
    ) {
        self.handle = handle
        self.userId = userId
        self.onError = onError
        _ec = StateObject(wrappedValue: EC(handle: handle, userId: userId))
        _errorHandler = StateObject(wrappedValue: ErrorHandler(onError: onError))
        _account = StateObject(wrappedValue: Account())
        _registrationSheet = StateObject(wrappedValue: RegistrationSheet())
        _myPageSheet = StateObject(wrappedValue: MyPageSheet())
    }

    public var body: some View {
        App()
            .environmentObject(ec)
            .environmentObject(errorHandler)
            .environmentObject(account)
            .environmentObject(registrationSheet)
            .environmentObject(myPageSheet)
            .task {
                do {
                    try await account.setup(ec: ec)
                } catch {
                    errorHandler.handle(error)
                }
            }
            .onChange(of: ECParams(handle: handle, userId: userId)) { newValue in
                ec.update(handle: newValue.handle, userId: newValue.userId)
            }
    }
}

@available(iOS 16.0, *)
public extension MyIDEALView {
    typealias OnError = (Error) -> Void
}
