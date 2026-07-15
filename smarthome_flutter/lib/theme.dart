import 'package:flutter/material.dart';

/// Design tokens — khóa theo spec mục 2
class AppColors {
  static const indigoTop = Color(0xFF3B3E9E); // đỉnh gradient nền tối
  static const indigoBottom = Color(0xFF2A2C7C); // đáy gradient, đậm hơn
  static const indigoDeep = Color(0xFF2E2F86); // chữ tiêu đề trên card trắng
  static const pinkAccent = Color(0xFFEC1E79); // hồng magenta: nút, điểm nhấn
  static const pinkLight = Color(0xFFF48FB1); // hồng nhạt cho cột biểu đồ
  static const textGrey = Color(0xFF8B8FB0); // chữ phụ trên nền trắng
  static const fieldBorder = Color(0xFFE0E0E0); // viền ô nhập
  static const cardWhite = Colors.white;
}

class AppRadius {
  static const double card = 16;
  static const double control = 12;
  static const double field = 10;
}

/// Nền gradient indigo dùng chung cho các màn nền tối
const indigoBackground = BoxDecoration(
  gradient: LinearGradient(
    colors: [AppColors.indigoTop, AppColors.indigoBottom],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  ),
);
