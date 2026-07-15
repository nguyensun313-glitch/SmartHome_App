import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// Màn điều khiển TV từ xa (theo mô hình remote smart TV):
/// nguồn, âm lượng + tắt tiếng, chuyển kênh, chọn nguồn vào
class TvView extends StatefulWidget {
  const TvView({super.key, required this.name});

  final String name;

  @override
  State<TvView> createState() => _TvViewState();
}

class _TvViewState extends State<TvView> {
  bool isOn = true;
  double volume = 0.4;
  bool muted = false;
  int channel = 12;
  int sourceIndex = 0;

  static const _sources = ['HDMI 1', 'HDMI 2', 'Netflix', 'YouTube'];

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: widget.name, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          // Nút nguồn to ở giữa: bật = hồng, tắt = mờ
          GestureDetector(
            key: const Key('tvPower'),
            onTap: () => setState(() => isOn = !isOn),
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn ? AppColors.pinkAccent : Colors.white.withValues(alpha: 0.15),
                border: Border.all(
                    color: isOn ? AppColors.pinkAccent : Colors.white.withValues(alpha: 0.4)),
              ),
              child: const Icon(Icons.power_settings_new, size: 32, color: Colors.white),
            ),
          ),
          const SizedBox(height: 24),
          // TV tắt thì các điều khiển bên dưới mờ đi và không bấm được
          Expanded(
            child: IgnorePointer(
              ignoring: !isOn,
              child: Opacity(
                opacity: isOn ? 1 : 0.4,
                child: ListView(
                  children: [
                    // Âm lượng: nút tắt tiếng + slider + %
                    CardView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.volume,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              IconButton(
                                key: const Key('tvMute'),
                                onPressed: () => setState(() => muted = !muted),
                                icon: Icon(muted ? Icons.volume_off : Icons.volume_up,
                                    color: AppColors.pinkAccent),
                              ),
                              Expanded(
                                child: CupertinoSlider(
                                  value: volume,
                                  activeColor: AppColors.pinkAccent,
                                  onChanged: muted ? null : (v) => setState(() => volume = v),
                                ),
                              ),
                              SizedBox(
                                width: 44,
                                child: Text(muted ? '0%' : '${(volume * 100).round()}%',
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.pinkAccent)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Kênh: nút -/+ hai bên số kênh
                    CardView(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(s.channel,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.indigoDeep)),
                          ),
                          _roundIconButton(
                            key: const Key('channelDown'),
                            icon: Icons.remove,
                            onTap: () => setState(() => channel = channel > 1 ? channel - 1 : 1),
                          ),
                          SizedBox(
                            width: 64,
                            child: Text('$channel',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.indigoDeep)),
                          ),
                          _roundIconButton(
                            key: const Key('channelUp'),
                            icon: Icons.add,
                            onTap: () => setState(() => channel = channel < 999 ? channel + 1 : 999),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Nguồn vào: chip chọn, cái đang chọn tô hồng
                    CardView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.inputSource,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (var i = 0; i < _sources.length; i++)
                                GestureDetector(
                                  onTap: () => setState(() => sourceIndex = i),
                                  child: Container(
                                    padding:
                                        const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                                    decoration: BoxDecoration(
                                      color: sourceIndex == i
                                          ? AppColors.pinkAccent
                                          : AppColors.pinkAccent.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(_sources[i],
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: sourceIndex == i
                                              ? Colors.white
                                              : AppColors.pinkAccent,
                                        )),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton({required Key key, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      key: key,
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pinkAccent, width: 1.5),
        ),
        child: Icon(icon, size: 20, color: AppColors.pinkAccent),
      ),
    );
  }
}
