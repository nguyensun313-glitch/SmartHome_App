import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets.dart';
import 'climate.dart';
import 'device_schedule.dart';
import 'dual_control.dart';
import 'fridge.dart';
import 'generic_device.dart';
import 'thermostat.dart';
import 'tv.dart';

/// 5.12 — Danh sách thiết bị kèm phần trăm (tab) + thêm thiết bị mới
class DevicesView extends StatefulWidget {
  const DevicesView({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<DevicesView> createState() => _DevicesViewState();
}

class _DevicesViewState extends State<DevicesView> {
  static const _baseIcons = [Icons.lightbulb_outline, Icons.bolt, Icons.ac_unit, Icons.music_note];

  // Các loại thiết bị chọn được khi thêm mới
  static const _iconChoices = [
    Icons.lightbulb_outline,
    Icons.bolt,
    Icons.ac_unit,
    Icons.music_note,
    Icons.tv,
    Icons.kitchen,
  ];

  // Thiết bị người dùng tự thêm — lưu bền vững vào SharedPreferences dạng JSON
  final List<Device> _added = [];

  @override
  void initState() {
    super.initState();
    // Nạp lại danh sách đã lưu từ lần dùng trước
    final raw = widget.prefs.getString('devices.added');
    if (raw != null) {
      for (final e in jsonDecode(raw) as List<dynamic>) {
        final m = e as Map<String, dynamic>;
        final idx = (m['icon'] as num).toInt().clamp(0, _iconChoices.length - 1);
        _added.add(Device(
          name: m['name'] as String,
          icon: _iconChoices[idx],
          value: (m['value'] as num?)?.toInt() ?? 0,
        ));
      }
    }
  }

  // Ghi danh sách xuống SharedPreferences (icon lưu theo chỉ số trong _iconChoices)
  void _saveAdded() {
    widget.prefs.setString(
      'devices.added',
      jsonEncode([
        for (final d in _added)
          {'name': d.name, 'icon': _iconChoices.indexOf(d.icon), 'value': d.value},
      ]),
    );
  }

  // mapping icon thiết bị -> màn điều khiển tương ứng
  Widget _screenFor(Device device) {
    if (device.icon == Icons.lightbulb_outline) return const DeviceScheduleView(); // đèn
    if (device.icon == Icons.bolt) return const DualControlView(); // ổ cắm
    if (device.icon == Icons.ac_unit) return const ClimateView(); // điều hòa
    if (device.icon == Icons.music_note) return const ThermostatView(); // loa
    if (device.icon == Icons.tv) return TvView(name: device.name); // TV: remote đầy đủ
    if (device.icon == Icons.kitchen) return FridgeView(name: device.name); // tủ lạnh
    // Loại khác (dự phòng): màn điều khiển chung, đúng tên + icon thiết bị
    return GenericDeviceView(name: device.name, icon: device.icon);
  }

  // Bottom sheet nhập tên + chọn loại -> thêm vào danh sách
  void _showAddSheet(AppStrings s) {
    final nameCtrl = TextEditingController();
    var iconIndex = 0;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true, // để sheet nhô lên trên bàn phím
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.addDevice,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.indigoDeep)),
              const SizedBox(height: 20),
              Text(s.deviceName, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
              const SizedBox(height: 8),
              TextField(
                key: const Key('newDeviceName'),
                controller: nameCtrl,
                decoration: InputDecoration(
                  hintText: s.deviceName,
                  contentPadding: const EdgeInsets.all(12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.field),
                    borderSide: const BorderSide(color: AppColors.fieldBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.field),
                    borderSide: const BorderSide(color: AppColors.pinkAccent),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(s.deviceType, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
              const SizedBox(height: 10),
              // Chọn loại: chấm tròn icon, cái đang chọn nền hồng
              Row(
                children: [
                  for (var i = 0; i < _iconChoices.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () => setSheetState(() => iconIndex = i),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: iconIndex == i
                                ? AppColors.pinkAccent
                                : AppColors.pinkAccent.withValues(alpha: 0.1),
                          ),
                          child: Icon(_iconChoices[i],
                              size: 20,
                              color: iconIndex == i ? Colors.white : AppColors.pinkAccent),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                title: s.add,
                onPressed: () {
                  final name = nameCtrl.text.trim();
                  setState(() {
                    _added.add(Device(
                      name: name.isEmpty ? s.newDevice : name,
                      icon: _iconChoices[iconIndex],
                      value: 0, // thiết bị mới thêm bắt đầu ở 0%
                    ));
                  });
                  _saveAdded(); // lưu bền vững, mở lại app vẫn còn
                  Navigator.of(sheetContext).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    final devices = [
      for (var i = 0; i < _baseIcons.length; i++)
        Device(name: s.deviceNames[i], icon: _baseIcons[i], value: 35),
      ..._added,
    ];
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.devices),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: devices.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, i) {
                final device = devices[i];
                return GestureDetector(
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => _screenFor(device))),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 36, child: Icon(device.icon, size: 22, color: AppColors.pinkAccent)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(device.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                              const SizedBox(height: 2),
                              Text(s.active, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
                            ],
                          ),
                        ),
                        Text('${device.value}%',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          PrimaryButton(title: s.addDevice, onPressed: () => _showAddSheet(s)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
