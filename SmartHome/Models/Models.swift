import Foundation

struct Room: Identifiable {
    let id = UUID()
    let name: String
    let systemImage: String
    let temp: Int
}

struct Device: Identifiable {
    let id = UUID()
    let name: String
    let systemImage: String
    let value: Int // phần trăm
}

struct SceneItem: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
}
