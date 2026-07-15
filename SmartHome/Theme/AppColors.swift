import SwiftUI

enum AppColors {
    static let indigoTop    = Color(hex: 0x3B3E9E) // đỉnh gradient nền tối
    static let indigoBottom = Color(hex: 0x2A2C7C) // đáy gradient, đậm hơn
    static let indigoDeep   = Color(hex: 0x2E2F86) // nền phẳng / chữ tiêu đề trên card trắng
    static let pinkAccent   = Color(hex: 0xEC1E79) // hồng magenta: nút, điểm nhấn, kim
    static let pinkLight    = Color(hex: 0xF48FB1) // hồng nhạt cho gradient cột biểu đồ
    static let textGrey     = Color(hex: 0x8B8FB0) // chữ phụ trên nền trắng
    static let fieldBorder  = Color(hex: 0xE0E0E0) // viền ô nhập
    static let cardWhite    = Color.white
}

extension LinearGradient {
    // Nền gradient indigo dùng chung cho các màn nền tối
    static let indigoBackground = LinearGradient(
        colors: [AppColors.indigoTop, AppColors.indigoBottom],
        startPoint: .top, endPoint: .bottom
    )
}
