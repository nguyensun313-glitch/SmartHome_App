import SwiftUI

// 5.10 — Danh sách kịch bản dạng text trên nền gradient
struct ScenesView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.scenesTitle, onBack: { onBack(); dismiss() })

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        let scenes = lang.strings.sceneItems
                        ForEach(scenes.indices, id: \.self) { i in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(scenes[i].0)
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.white)
                                Text(scenes[i].1)
                                    .font(AppFont.body)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            .padding(.vertical, 18)

                            if i != scenes.indices.last {
                                Divider().opacity(0.2)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { ScenesView(onBack: {}) }
        .environment(LanguageManager())
}
