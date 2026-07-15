import SwiftUI

// Thiết bị người dùng tự thêm — lưu bền vững vào UserDefaults dạng JSON
struct AddedDevice: Codable, Identifiable {
    var id: String { name + String(iconIndex) }
    let name: String
    let iconIndex: Int // chỉ số trong DevicesView.iconChoices
    let value: Int
}

// 5.12 — Danh sách thiết bị kèm phần trăm (tab) + thêm thiết bị mới
struct DevicesView: View {
    @Environment(LanguageManager.self) private var lang

    // Icon cố định của 4 thiết bị gốc; tên theo ngôn ngữ (mapping theo thứ tự)
    private let icons = ["lightbulb", "bolt.fill", "snowflake", "music.note"]

    // Các loại thiết bị chọn được khi thêm mới
    static let iconChoices = ["lightbulb", "bolt.fill", "snowflake", "music.note", "tv", "refrigerator"]

    @State private var added: [AddedDevice] = DevicesView.loadAdded()
    @State private var showAddSheet = false

    static func loadAdded() -> [AddedDevice] {
        guard let data = UserDefaults.standard.data(forKey: "devices.added") else { return [] }
        return (try? JSONDecoder().decode([AddedDevice].self, from: data)) ?? []
    }

    private func saveAdded() {
        if let data = try? JSONEncoder().encode(added) {
            UserDefaults.standard.set(data, forKey: "devices.added")
        }
    }

    private var devices: [Device] {
        var list = zip(lang.strings.deviceNames, icons).map { name, icon in
            Device(name: name, systemImage: icon, value: 35)
        }
        list += added.map { d in
            Device(name: d.name,
                   systemImage: Self.iconChoices[min(d.iconIndex, Self.iconChoices.count - 1)],
                   value: d.value)
        }
        return list
    }

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.devices)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        ForEach(devices) { device in
                            // mapping thiết bị -> màn điều khiển tương ứng
                            NavigationLink(value: route(for: device)) {
                                deviceRow(device)
                            }
                        }
                    }
                }

                PrimaryButton(title: lang.strings.addDevice, action: { showAddSheet = true })
                    .padding(.bottom, 8)
            }
            .padding(.horizontal, 20)
        }
        .sheet(isPresented: $showAddSheet) {
            AddDeviceSheet { name, iconIndex in
                // mapping state: thêm vào danh sách + ghi bền vững xuống UserDefaults
                let finalName = name.isEmpty ? lang.strings.newDevice : name
                added.append(AddedDevice(name: finalName, iconIndex: iconIndex, value: 0))
                saveAdded()
            }
            .presentationDetents([.height(380)])
        }
    }

    // Chọn Route theo loại thiết bị
    private func route(for device: Device) -> Route {
        switch device.systemImage {
        case "lightbulb":    return .deviceSchedule // đèn -> điều khiển đèn + hẹn giờ
        case "bolt.fill":    return .dualControl    // ổ cắm -> 2 thanh trượt
        case "snowflake":    return .climate        // điều hòa -> vòng tròn khí hậu
        case "music.note":   return .thermostat     // loa -> màn có tab Loa
        case "tv":           return .tv(name: device.name)     // TV: remote đầy đủ
        case "refrigerator": return .fridge(name: device.name) // tủ lạnh
        default:             return .generic(name: device.name, icon: device.systemImage)
        }
    }

    private func deviceRow(_ device: Device) -> some View {
        HStack(spacing: 14) {
            Image(systemName: device.systemImage)
                .font(.system(size: 22))
                .foregroundColor(AppColors.pinkAccent)
                .frame(width: 36)
            VStack(alignment: .leading, spacing: 2) {
                Text(device.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(AppColors.indigoDeep)
                Text(lang.strings.active)
                    .font(.system(size: 12))
                    .foregroundColor(AppColors.textGrey)
            }
            Spacer()
            Text("\(device.value)%")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(AppColors.pinkAccent)
        }
        .padding(16)
        .background(RoundedRectangle(cornerRadius: AppRadius.card).fill(AppColors.cardWhite))
    }
}

// Sheet nhập tên + chọn loại thiết bị
struct AddDeviceSheet: View {
    let onAdd: (String, Int) -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var name = ""
    @State private var iconIndex = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(lang.strings.addDevice)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(AppColors.indigoDeep)
                .padding(.top, 24)

            Text(lang.strings.deviceName)
                .font(.system(size: 13)).foregroundColor(AppColors.textGrey)
            TextField(lang.strings.deviceName, text: $name)
                .accessibilityIdentifier("newDeviceName")
                .padding(12)
                .overlay(RoundedRectangle(cornerRadius: AppRadius.field).stroke(AppColors.fieldBorder))

            Text(lang.strings.deviceType)
                .font(.system(size: 13)).foregroundColor(AppColors.textGrey)
            // Chọn loại: chấm tròn icon, cái đang chọn nền hồng
            HStack(spacing: 12) {
                ForEach(DevicesView.iconChoices.indices, id: \.self) { i in
                    Button { iconIndex = i } label: {
                        Image(systemName: DevicesView.iconChoices[i])
                            .font(.system(size: 17))
                            .foregroundColor(iconIndex == i ? .white : AppColors.pinkAccent)
                            .frame(width: 44, height: 44)
                            .background(Circle().fill(iconIndex == i
                                ? AppColors.pinkAccent
                                : AppColors.pinkAccent.opacity(0.1)))
                    }
                    .accessibilityIdentifier("deviceType\(i)")
                }
                Spacer()
            }

            PrimaryButton(title: lang.strings.add) {
                onAdd(name.trimmingCharacters(in: .whitespaces), iconIndex)
                dismiss()
            }
            Spacer()
        }
        .padding(.horizontal, 24)
        .background(Color.white)
    }
}

#Preview {
    NavigationStack { DevicesView() }
        .environment(LanguageManager())
}
