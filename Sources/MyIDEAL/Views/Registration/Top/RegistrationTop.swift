import SwiftUI

@available(iOS 16.0, *)
struct RegistrationTop: View {
    var trialButtonAction: () -> Void
    var fitButtonAction: () -> Void

    var body: some View {
        ZStack {
            Color.semantic.background.primary.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    Text("簡単サイズマッチング")
                        .style(.headingM)
                        .foregroundStyle(.semantic.text.primary)
                        .padding(.vertical, .no3)
                        .frame(maxWidth: .content)

                    VStack(spacing: .no3) {
                        ZStack(alignment: .bottom) {
                            VStack(spacing: 0) {
                                Text("いつもの靴を登録するだけで\nAIがぴったりのサイズをおすすめ")
                                    .style(size: 18, weight: .bold, lineHeight: 18 * 1.4, letterSpacingEm: 0.04)
                                    .foregroundStyle(.semantic.text.contrast)
                                    .multilineTextAlignment(.center)

                                Image(decorative: "mobile", bundle: .assets)
                                    .resizable().scaledToFit()
                                    .frame(height: 165)
                            }
                            .padding(.top, 22)
                            .frame(maxWidth: .infinity)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(stops: [
                                        .init(color: Color.rgb(red: 49, green: 144, blue: 216), location: 0.2871),
                                        .init(color: Color.rgb(red: 137, green: 191, blue: 232), location: 0.7155),
                                        .init(color: Color.rgb(red: 225, green: 237, blue: 248), location: 1.0),
                                    ]),
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )

                            Image(decorative: "wave", bundle: .assets)
                                .resizable()
                                .frame(height: 30)
                                .frame(maxWidth: .infinity)
                                .ignoresSafeArea(.container, edges: .horizontal)
                        }

                        VStack(spacing: .no1) {
                            MatchingButton(
                                type: .trial,
                                action: trialButtonAction
                            )

                            MatchingButton(
                                type: .fit,
                                action: fitButtonAction
                            )
                        }
                        .frame(maxWidth: .content)

                        HStack(spacing: 0) {
                            Spacer(minLength: 0)

                            Link(destination: URL(string: URLs.guide.rawValue)!) {
                                HStack(alignment: .bottom, spacing: .no1) {
                                    Image(decorative: "helpOutlined", bundle: .assets)
                                        .resizable().scaledToFit()
                                        .frame(height: 20)

                                    Text("簡単サイズマッチングについて詳しく")
                                        .style(.spanMRegular)
                                        .foregroundStyle(.semantic.text.lighten)
                                        .underline()
                                }
                                .padding(.horizontal, .no2)
                            }
                        }
                        .frame(maxWidth: .content)
                    }
                }
                .padding(.bottom, .no10)
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    RegistrationTop(trialButtonAction: {}, fitButtonAction: {})
}
