import SwiftUI

// Biểu đồ cột đơn giản: cột nổi bật dùng gradient hồng
struct BarChartView: View {
    let values: [Double]
    let labels: [String]
    var highlightIndex: Int = -1
    var body: some View {
        GeometryReader { geo in
            let maxV = values.max() ?? 1
            HStack(alignment: .bottom, spacing: 0) {
                ForEach(values.indices, id: \.self) { i in
                    VStack(spacing: 6) {
                        Spacer()
                        RoundedRectangle(cornerRadius: 6)
                            .fill(i == highlightIndex
                                  ? AnyShapeStyle(LinearGradient(colors: [AppColors.pinkAccent, AppColors.pinkLight],
                                                                 startPoint: .top, endPoint: .bottom))
                                  : AnyShapeStyle(AppColors.pinkLight.opacity(0.4)))
                            .frame(width: geo.size.width / CGFloat(values.count) * 0.45,
                                   height: CGFloat(values[i] / maxV) * (geo.size.height - 28))
                        Text(labels[i]).font(.system(size: 11))
                            .foregroundColor(i == highlightIndex ? AppColors.pinkAccent : AppColors.textGrey)
                    }
                    .frame(width: geo.size.width / CGFloat(values.count))
                }
            }
        }
        .frame(height: 180)
    }
}

#Preview {
    BarChartView(values: [8, 12, 10, 21, 14, 9, 11],
                 labels: ["T2", "T3", "T4", "T5", "T6", "T7", "CN"],
                 highlightIndex: 3)
        .padding()
        .background(Color.white)
}
