import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DashboardStat {
  final IconData icon;
  final num value;
  final String label;

  const DashboardStat({
    required this.icon,
    required this.value,
    required this.label,
  });
}