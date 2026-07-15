import 'package:flutter/material.dart';

/// Model dữ liệu mock
class Room {
  const Room({required this.name, required this.icon, required this.temp});
  final String name;
  final IconData icon;
  final int temp;
}

class Device {
  const Device({required this.name, required this.icon, required this.value});
  final String name;
  final IconData icon;
  final int value; // phần trăm
}
