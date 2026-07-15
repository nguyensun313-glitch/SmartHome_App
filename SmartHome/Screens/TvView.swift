import SwiftUI

// Màn điều khiển TV từ xa: nguồn, âm lượng + tắt tiếng, chuyển kênh, nguồn vào
struct TvView: View {
    let name: String
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var isOn = true
    @State private var volume = 0.4
    @State private var muted = false
    @State private var channel = 12
    @State private var sourceIndex = 0

    private let sources = ["HDMI 1", "HDMI 2", "Netflix", "YouTube"]

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: name, onBack: { onBack(); dismiss() })

                // Nút nguồn to ở giữa: bật = hồng, tắt = mờ
                Button { isOn.toggle() } label: {
                    Image(systemName: "power")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 72, height: 72)
                        .background(Circle().fill(isOn ? AppColors.pinkAccent : .white.opacity(0.15)))
                        .overlay(Circle().stroke(isOn ? AppColors.pinkAccent : .white.opacity(0.4)))
                }
                .accessibilityIdentifier("tvPower")

                // TV tắt thì các điều khiển bên dưới mờ đi và không bấm được
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        // Âm lượng: nút tắt tiếng + slider + %
                        CardView {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(lang.strings.volume)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(AppColors.indigoDeep)
                                HStack(spacing: 10) {
                                    Button { muted.toggle() } label: {
                                        Image(systemName: muted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                                            .foregroundColor(AppColors.pinkAccent)
                                    }
                                    .accessibilityIdentifier("tvMute")
                                    Slider(value: $volume)
                                        .tint(AppColors.pinkAccent)
                                        .disabled(muted)
                                    Text(muted ? "0%" : "\(Int(volume * 100))%")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(AppColors.pinkAccent)
                                        .frame(width: 44, alignment: .trailing)
                                }
                            }
                        }

                        // Kênh: nút -/+ hai bên số kênh
                        CardView {
                            HStack {
                                Text(lang.strings.channel)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(AppColors.indigoDeep)
                                Spacer()
                                roundButton(icon: "minus", id: "channelDown") {
                                    if channel > 1 { channel -= 1 }
                                }
                                Text("\(channel)")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(AppColors.indigoDeep)
                                    .frame(width: 64)
                                roundButton(icon: "plus", id: "channelUp") {
                                    if channel < 999 { channel += 1 }
                                }
                            }
                        }

                        // Nguồn vào: chip chọn, cái đang chọn tô hồng
                        CardView {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(lang.strings.inputSource)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(AppColors.indigoDeep)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                HStack(spacing: 10) {
                                    ForEach(sources.indices, id: \.self) { i in
                                        Button { sourceIndex = i } label: {
                                            Text(sources[i])
                                                .font(.system(size: 13, weight: .semibold))
                                                .foregroundColor(sourceIndex == i ? .white : AppColors.pinkAccent)
                                                .padding(.horizontal, 14).padding(.vertical, 9)
                                                .background(Capsule().fill(sourceIndex == i
                                                    ? AppColors.pinkAccent
                                                    : AppColors.pinkAccent.opacity(0.08)))
                                        }
                                    }
                                    Spacer()
                                }
                            }
                        }
                    }
                }
                .opacity(isOn ? 1 : 0.4)
                .disabled(!isOn) // mapping state: tắt nguồn -> khóa toàn bộ điều khiển
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func roundButton(icon: String, id: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppColors.pinkAccent)
                .frame(width: 40, height: 40)
                .overlay(Circle().stroke(AppColors.pinkAccent, lineWidth: 1.5))
        }
        .accessibilityIdentifier(id)
    }
}

#Preview {
    NavigationStack { TvView(name: "TV phòng khách", onBack: {}) }
        .environment(LanguageManager())
}
