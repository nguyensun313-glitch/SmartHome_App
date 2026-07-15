import SwiftUI

// 5.6 — Thống kê điện tiêu thụ: 3 trang tuần lướt ngang, chấm phân trang theo trang thật
struct StatisticsView: View {
    @Environment(LanguageManager.self) private var lang

    // Mock data 3 tuần x 7 ngày (kWh)
    private let monthValues: [[Double]] = [
        [9, 13, 11, 21, 14, 8, 12],
        [7, 10, 13, 9, 15, 11, 12],
        [10, 14, 9, 18, 12, 16, 11],
    ]

    @State private var page = 0 // trang tuần đang xem

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.statistics)

                CardView {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(lang.strings.powerConsumption)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(AppColors.indigoDeep)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // Lướt ngang đổi tháng; chấm dưới cập nhật theo trang
                        TabView(selection: $page) {
                            ForEach(monthValues.indices, id: \.self) { i in
                                monthPage(i).tag(i)
                            }
                        }
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        .frame(height: 300)
                    }
                }

                // 3 chấm phân trang: chấm sáng = trang hiện tại
                HStack(spacing: 8) {
                    ForEach(monthValues.indices, id: \.self) { i in
                        Circle()
                            .fill(i == page ? AppColors.pinkAccent : Color.white.opacity(0.4))
                            .frame(width: 7, height: 7)
                            .animation(.easeInOut(duration: 0.2), value: page)
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
        }
    }

    private func monthPage(_ index: Int) -> some View {
        let values = monthValues[index]
        // Chỉ số tính thật từ data: trung bình + cao nhất, cột cao nhất được highlight
        let peak = values.max() ?? 0
        let average = Int(values.reduce(0, +) / Double(values.count))
        let highlight = values.firstIndex(of: peak) ?? -1

        return VStack(alignment: .leading, spacing: 16) {
            Text(lang.strings.weekCaptions[index])
                .font(.system(size: 13))
                .foregroundColor(AppColors.textGrey)

            BarChartView(values: values, labels: lang.strings.dayLabels, highlightIndex: highlight)

            legendRow(color: AppColors.pinkLight, label: lang.strings.dailyAverage, value: "\(average) kWh")
            legendRow(color: AppColors.pinkAccent, label: lang.strings.peak, value: "\(Int(peak)) kWh")
        }
    }

    private func legendRow(color: Color, label: String, value: String) -> some View {
        HStack(spacing: 10) {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(AppColors.textGrey)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(AppColors.indigoDeep)
        }
    }
}

#Preview {
    StatisticsView()
        .environment(LanguageManager())
}
