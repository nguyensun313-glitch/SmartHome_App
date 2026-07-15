import SwiftUI

// 5.4 — Lưới phòng 2 cột trên nền gradient (tab Home)
struct RoomsView: View {
    @Environment(LanguageManager.self) private var lang

    // Icon + nhiệt độ cố định; tên phòng lấy theo ngôn ngữ (mapping theo thứ tự)
    private let icons = ["bed.double", "sofa", "chair", "bathtub", "tv", "refrigerator"]
    private let temps = [24, 24, 23, 24, 24, 24]

    private var rooms: [Room] {
        zip(zip(lang.strings.roomNames, icons), temps).map { pair, temp in
            Room(name: pair.0, systemImage: pair.1, temp: temp)
        }
    }

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.home, subtitle: lang.strings.roomsSubtitle)

                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(rooms) { room in
                            // Bấm ô phòng -> push màn điều khiển phòng khách
                            NavigationLink(value: Route.livingRoom) {
                                roomCell(room)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func roomCell(_ room: Room) -> some View {
        VStack(spacing: 12) {
            Spacer()
            Image(systemName: room.systemImage)
                .font(.system(size: 40))
                .foregroundColor(AppColors.pinkAccent)
            Spacer()
            Text(room.name)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(AppColors.indigoDeep)
            Text("\(room.temp)°")
                .font(AppFont.body)
                .foregroundColor(AppColors.textGrey)
                .padding(.bottom, 16)
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .background(RoundedRectangle(cornerRadius: AppRadius.card).fill(AppColors.cardWhite))
    }
}

#Preview {
    NavigationStack { RoomsView() }
        .environment(LanguageManager())
}
