import SwiftUI

enum AppFont {
    static let headline = Font.system(size: 34, weight: .bold)
    static let title    = Font.system(size: 22, weight: .semibold)
    static let body     = Font.system(size: 14, weight: .regular)
    static let label    = Font.system(size: 15, weight: .bold)
}

enum AppRadius {
    static let card: CGFloat    = 16
    static let control: CGFloat = 12
    static let field: CGFloat   = 10
}
