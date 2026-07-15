import XCTest

// UI test tự động: luồng chính + phủ đủ 12 màn + state đổi thật
final class SmartHomeFlowTests: XCTestCase {

    // Đăng nhập vào tab chính (dùng chung cho các test)
    // Ép tiếng Việt qua NSArgumentDomain để test ổn định dù người dùng đã đổi ngôn ngữ
    private func signIn(_ app: XCUIApplication) {
        // Ép tiếng Việt + xoá thiết bị tự thêm để mỗi test chạy độc lập
        app.launchArguments += ["-app.language", "vi", "-reset-devices", "1"]
        app.launch()
        let startButton = app.buttons["BẮT ĐẦU"]
        XCTAssertTrue(startButton.waitForExistence(timeout: 5), "Thiếu nút Bắt đầu ở màn Welcome")
        startButton.tap()
        let signInButton = app.buttons["ĐĂNG NHẬP"]
        XCTAssertTrue(signInButton.waitForExistence(timeout: 5), "Thiếu nút Đăng nhập")
        signInButton.tap()
        XCTAssertTrue(app.tabBars.firstMatch.waitForExistence(timeout: 5), "Tab bar không xuất hiện")
    }

    private func goBack(_ app: XCUIApplication) {
        app.buttons["screenHeaderBack"].tap()
    }

    func testMainFlow() {
        let app = XCUIApplication()
        signIn(app)
        let tabBar = app.tabBars.firstMatch
        XCTAssertEqual(tabBar.buttons.count, 5, "Phải có 5 tab")

        // Tab Home: bấm ô "Phòng ngủ" -> push màn Phòng khách
        let bedroomCell = app.buttons.containing(NSPredicate(format: "label CONTAINS 'Phòng ngủ'")).firstMatch
        XCTAssertTrue(bedroomCell.waitForExistence(timeout: 5), "Thiếu ô Phòng ngủ trong lưới phòng")
        bedroomCell.tap()
        XCTAssertTrue(app.staticTexts["Phòng khách"].waitForExistence(timeout: 5), "Không push được sang màn Phòng khách")

        // State đổi thật: gạt toggle Đèn trần
        let firstSwitch = app.switches.firstMatch
        XCTAssertTrue(firstSwitch.waitForExistence(timeout: 5), "Thiếu toggle trong màn Phòng khách")
        let before = firstSwitch.value as? String
        firstSwitch.tap()
        let after = firstSwitch.value as? String
        XCTAssertNotEqual(before, after, "Toggle không đổi state")

        goBack(app)
        XCTAssertTrue(app.staticTexts["Các phòng"].waitForExistence(timeout: 5), "Không pop về được màn Các phòng")

        // Chuyển qua từng tab còn lại
        tabBar.buttons.element(boundBy: 1).tap()
        XCTAssertTrue(app.staticTexts["Thiết bị"].waitForExistence(timeout: 5), "Tab Thiết bị không hiển thị")
        tabBar.buttons.element(boundBy: 2).tap()
        XCTAssertTrue(app.staticTexts["Thống kê"].waitForExistence(timeout: 5), "Tab Thống kê không hiển thị")
        // Lướt trái đổi trang tuần, chấm phân trang cập nhật
        XCTAssertTrue(app.staticTexts["Tuần 1, Tháng 7 2026"].waitForExistence(timeout: 5), "Thiếu trang Tuần 1")
        app.swipeLeft()
        XCTAssertTrue(app.staticTexts["Tuần 2, Tháng 7 2026"].waitForExistence(timeout: 5), "Lướt không đổi sang Tuần 2")
        tabBar.buttons.element(boundBy: 3).tap()
        XCTAssertTrue(app.staticTexts["Menu"].waitForExistence(timeout: 5), "Tab Menu không hiển thị")
        tabBar.buttons.element(boundBy: 4).tap()
        XCTAssertTrue(app.staticTexts["Hồ sơ"].waitForExistence(timeout: 5), "Tab Hồ sơ không hiển thị")
    }

    func testAllControlScreens() {
        let app = XCUIApplication()
        signIn(app)
        let tabBar = app.tabBars.firstMatch

        // Tab Thiết bị: mỗi dòng push đúng màn điều khiển
        tabBar.buttons.element(boundBy: 1).tap()

        // Đèn phòng khách -> DeviceScheduleView
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Đèn phòng khách'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Bật đèn"].waitForExistence(timeout: 5), "Không mở được màn điều khiển đèn")
        goBack(app)

        // Ổ cắm thông minh -> DualControlView (67% mặc định)
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Ổ cắm thông minh'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["67%"].waitForExistence(timeout: 5), "Không mở được màn 2 thanh trượt")
        goBack(app)

        // Điều hòa -> ClimateView (22.4°C)
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Điều hòa'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["22.4°C"].waitForExistence(timeout: 5), "Không mở được màn khí hậu")
        goBack(app)

        // Loa nhạc -> ThermostatView: dial 27°, bấm + thành 28°
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Loa nhạc'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["27°"].waitForExistence(timeout: 5), "Không mở được màn mặt số")
        app.buttons["dialPlus"].tap()
        XCTAssertTrue(app.staticTexts["28°"].waitForExistence(timeout: 5), "Nút + không tăng nhiệt độ")
        app.buttons["dialMinus"].tap()
        XCTAssertTrue(app.staticTexts["27°"].waitForExistence(timeout: 5), "Nút - không giảm nhiệt độ")

        // Chuyển tab Độ ẩm: dial đổi nội dung thật (45%, +5 -> 50%)
        app.buttons["Độ ẩm"].tap()
        XCTAssertTrue(app.staticTexts["45%"].waitForExistence(timeout: 5), "Tab Độ ẩm không đổi dial")
        app.buttons["dialPlus"].tap()
        XCTAssertTrue(app.staticTexts["50%"].waitForExistence(timeout: 5), "Nút + không tăng độ ẩm")
        goBack(app)

        // Tab Menu: Lịch hẹn giờ + Kịch bản
        tabBar.buttons.element(boundBy: 3).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Lịch hẹn giờ'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Bật đèn"].waitForExistence(timeout: 5), "Menu không mở được Lịch hẹn giờ")
        goBack(app)
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Kịch bản'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Buổi sáng"].waitForExistence(timeout: 5), "Menu không mở được Kịch bản")
        goBack(app)
    }

    func testMenuActions() {
        let app = XCUIApplication()
        signIn(app)
        let tabBar = app.tabBars.firstMatch

        // Cài đặt -> push màn Settings
        tabBar.buttons.element(boundBy: 3).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Cài đặt'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Thông báo"].waitForExistence(timeout: 5), "Không mở được màn Cài đặt")
        goBack(app)

        // Tổng quan -> nhảy sang tab Nhà
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Tổng quan'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Các phòng"].waitForExistence(timeout: 5), "Tổng quan không nhảy sang tab Nhà")

        // Thiết bị -> nhảy sang tab Thiết bị
        tabBar.buttons.element(boundBy: 3).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Thiết bị'")).firstMatch.tap()
        XCTAssertTrue(app.buttons["THÊM THIẾT BỊ"].waitForExistence(timeout: 5), "Thiết bị không nhảy sang tab Thiết bị")

        // Thống kê -> nhảy sang tab Thống kê
        tabBar.buttons.element(boundBy: 3).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Thống kê'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Điện tiêu thụ"].waitForExistence(timeout: 5), "Thống kê không nhảy sang tab Thống kê")

        // Đăng xuất -> quay về màn Welcome
        tabBar.buttons.element(boundBy: 3).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Đăng xuất'")).firstMatch.tap()
        XCTAssertTrue(app.buttons["BẮT ĐẦU"].waitForExistence(timeout: 5), "Đăng xuất không về màn Welcome")
    }

    func testAddDeviceFridgeTv() {
        let app = XCUIApplication()
        signIn(app)
        app.tabBars.firstMatch.buttons.element(boundBy: 1).tap()

        // Thêm tủ lạnh
        app.buttons["THÊM THIẾT BỊ"].tap()
        let nameField = app.textFields["newDeviceName"]
        XCTAssertTrue(nameField.waitForExistence(timeout: 5), "Sheet thêm thiết bị không mở")
        nameField.tap()
        nameField.typeText("Tủ lạnh bếp")
        app.buttons["deviceType5"].tap() // refrigerator
        app.buttons["THÊM"].tap()

        // Mở màn tủ lạnh: đúng tên + đủ điều khiển
        let fridgeRow = app.buttons.containing(NSPredicate(format: "label CONTAINS 'Tủ lạnh bếp'")).firstMatch
        XCTAssertTrue(fridgeRow.waitForExistence(timeout: 5), "Thiết bị mới không xuất hiện")
        fridgeRow.tap()
        XCTAssertTrue(app.staticTexts["Ngăn mát"].waitForExistence(timeout: 5), "Không mở được màn tủ lạnh")
        XCTAssertTrue(app.staticTexts["Ngăn đông"].exists)
        goBack(app)

        // Thêm TV và điều khiển remote
        app.buttons["THÊM THIẾT BỊ"].tap()
        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        nameField.tap()
        nameField.typeText("TV phòng khách")
        app.buttons["deviceType4"].tap() // tv
        app.buttons["THÊM"].tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'TV phòng khách'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Âm lượng"].waitForExistence(timeout: 5), "Không mở được màn TV")

        // Kênh 12 -> 13
        app.buttons["channelUp"].tap()
        XCTAssertTrue(app.staticTexts["13"].waitForExistence(timeout: 5), "Nút + kênh không hoạt động")
        // Tắt tiếng -> 0%
        app.buttons["tvMute"].tap()
        XCTAssertTrue(app.staticTexts["0%"].waitForExistence(timeout: 5), "Mute không hiển thị 0%")
        // Tắt nguồn -> điều khiển bị khóa
        app.buttons["tvPower"].tap()
        XCTAssertFalse(app.buttons["channelUp"].isEnabled, "Tắt nguồn nhưng nút kênh vẫn bấm được")
        goBack(app)

        // Lưu bền vững: khởi động lại app (không reset) -> thiết bị vẫn còn
        app.terminate()
        let app2 = XCUIApplication()
        app2.launchArguments = ["-app.language", "vi"]
        app2.launch()
        app2.buttons["BẮT ĐẦU"].tap()
        XCTAssertTrue(app2.buttons["ĐĂNG NHẬP"].waitForExistence(timeout: 5))
        app2.buttons["ĐĂNG NHẬP"].tap()
        XCTAssertTrue(app2.tabBars.firstMatch.waitForExistence(timeout: 5))
        app2.tabBars.firstMatch.buttons.element(boundBy: 1).tap()
        XCTAssertTrue(
            app2.buttons.containing(NSPredicate(format: "label CONTAINS 'Tủ lạnh bếp'")).firstMatch
                .waitForExistence(timeout: 5),
            "Thiết bị tự thêm không được lưu bền vững")
    }

    func testClimateQuickActionsAndAdjust() {
        let app = XCUIApplication()
        signIn(app)
        app.tabBars.firstMatch.buttons.element(boundBy: 1).tap()
        app.buttons.containing(NSPredicate(format: "label CONTAINS 'Điều hòa'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["22.4°C"].waitForExistence(timeout: 5))

        // Quick-action bấm được (bật đèn nhanh)
        app.buttons["quickAction0"].tap()

        // Bảng chỉnh nhiệt độ: kéo slider -> nhiệt độ đổi khỏi 22.4
        app.buttons["CHỈNH NHIỆT ĐỘ"].tap()
        let slider = app.sliders.firstMatch
        XCTAssertTrue(slider.waitForExistence(timeout: 5), "Sheet chỉnh nhiệt độ không mở")
        slider.adjust(toNormalizedSliderPosition: 0.9)
        XCTAssertFalse(app.staticTexts["22.4°C"].exists, "Kéo slider nhưng nhiệt độ không đổi")
    }

    func testSignInBack() {
        let app = XCUIApplication()
        app.launchArguments += ["-app.language", "vi"]
        app.launch()

        // Vào màn Đăng nhập rồi bấm back -> phải quay về Welcome
        app.buttons["BẮT ĐẦU"].tap()
        XCTAssertTrue(app.buttons["ĐĂNG NHẬP"].waitForExistence(timeout: 5))
        app.buttons["signInBack"].tap()
        XCTAssertTrue(app.buttons["BẮT ĐẦU"].waitForExistence(timeout: 5), "Back ở Đăng nhập không về Welcome")
    }

    func testProfile() {
        let app = XCUIApplication()
        signIn(app)

        // Tab Hồ sơ
        app.tabBars.firstMatch.buttons.element(boundBy: 4).tap()
        XCTAssertTrue(app.staticTexts["Nhà của tôi"].waitForExistence(timeout: 5), "Thiếu card Nhà của tôi")

        // Sửa tên: xoá hết rồi gõ tên mới
        let nameField = app.textFields.element(boundBy: 0)
        XCTAssertTrue(nameField.waitForExistence(timeout: 5), "Thiếu ô Họ tên")
        nameField.tap()
        let current = (nameField.value as? String) ?? ""
        nameField.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: current.count))
        nameField.typeText("Test User")

        // Vuốt để ẩn bàn phím rồi bấm Lưu
        app.swipeUp()
        app.buttons["LƯU"].tap()
        XCTAssertTrue(app.staticTexts["Đã lưu"].waitForExistence(timeout: 5), "Không hiện xác nhận Đã lưu")
        XCTAssertTrue(app.staticTexts["Test User"].exists, "Tên hiển thị chưa cập nhật sau khi lưu")

        // Đăng xuất từ Hồ sơ -> về Welcome
        app.buttons["ĐĂNG XUẤT"].tap()
        XCTAssertTrue(app.buttons["BẮT ĐẦU"].waitForExistence(timeout: 5), "Đăng xuất từ Hồ sơ không về Welcome")
    }

    func testLanguageSwitch() {
        let app = XCUIApplication()
        app.launchArguments += ["-app.language", "vi"]
        app.launch()

        // Đổi ngôn ngữ ngay ở màn Welcome bằng nút EN/VI góc phải
        let toggle = app.buttons["languageToggle"]
        XCTAssertTrue(toggle.waitForExistence(timeout: 5), "Thiếu nút đổi ngôn ngữ ở Welcome")
        XCTAssertTrue(app.buttons["BẮT ĐẦU"].exists, "Mặc định phải là tiếng Việt")
        toggle.tap()
        XCTAssertTrue(app.buttons["GET STARTED"].waitForExistence(timeout: 5), "Không chuyển được sang tiếng Anh")

        // Vào app bằng tiếng Anh
        app.buttons["GET STARTED"].tap()
        XCTAssertTrue(app.buttons["SIGN IN"].waitForExistence(timeout: 5), "Màn Sign in chưa sang tiếng Anh")
        app.buttons["SIGN IN"].tap()

        // Menu: dòng Ngôn ngữ đổi ngược lại về tiếng Việt, UI cập nhật tức thì
        let tabBar = app.tabBars.firstMatch
        XCTAssertTrue(tabBar.waitForExistence(timeout: 5))
        tabBar.buttons.element(boundBy: 3).tap()
        XCTAssertTrue(app.staticTexts["Log out"].waitForExistence(timeout: 5), "Menu chưa hiển thị tiếng Anh")
        app.buttons["languageRow"].tap()
        XCTAssertTrue(app.staticTexts["Đăng xuất"].waitForExistence(timeout: 5), "Không đổi lại được tiếng Việt từ Menu")
    }
}
