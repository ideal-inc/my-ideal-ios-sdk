import SwiftUI

@available(iOS 16.0, *)
struct RegisteredShoesListContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @EnvironmentObject private var myPageSheet: MyPageSheet
    @State private var isLoading: Bool = false
    @State private var contentId: String?
    @State private var isPresentedConfirmation: Bool = false
    @State private var shoesList: [RegisteredShoesList.ItemOption] = []
    var registeredShoes: any RegisteredShoesProtocol.Type = RegisteredShoes.self
    var auth: any AuthProtocol = Auth.shared

    var body: some View {
        RegisteredShoesList(
            accountPromptProps: .make(ec: ec, account: account, errorHandler: errorHandler, isLoading: $isLoading),
            isAuthenticated: account.isAuthenticated,
            isLoading: account.isLoading || isLoading,
            hasError: errorHandler.hasError,
            shoesList: shoesList,
            addShoesButtonAction: {
                myPageSheet.close()
                registrationSheet.open()
            }
        )
        .alert("データ削除", isPresented: $isPresentedConfirmation) {
            Button("戻る") {
                isPresentedConfirmation = false
            }
            Button("削除する") {
                Task {
                    do {
                        isLoading = true
                        defer {
                            isLoading = false
                        }

                        guard let contentId else {
                            throw CommonError.unexpectedCondition("contentId が nil です。")
                        }

                        try await registeredShoes.delete(id: contentId, auth: auth)

                        async let shoesListUpdate: Void = updateShoesList()
                        async let accountUpdate: Void = account.mutate(ec: ec)
                        try await shoesListUpdate
                        try await accountUpdate
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            }
        } message: {
            Text("シューズ一覧からデータを削除してもよいでしょうか。")
        }
        // NOTE: ログインされた時も shoesList を更新する
        .task(id: account.isAuthenticated) {
            do {
                isLoading = true
                defer {
                    isLoading = false
                }

                try await updateShoesList()
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}

@MainActor
@available(iOS 16.0, *)
extension RegisteredShoesListContainer {
    private func updateShoesList() async throws {
        let result = try await registeredShoes.get(auth: auth)
        shoesList = result.contents.map { content in
            RegisteredShoesList.ItemOption(
                imageUrl: content.imageUrl.flatMap { URL(string: $0) },
                brandName: content.brandName,
                title: content.title,
                sizeName: content.sizeName,
                heelHeightCategory: content.heelHeightCategory,
                deleteButtonAction: {
                    contentId = content.id
                    isPresentedConfirmation = true
                }
            )
        }
    }
}
