import 'package:flutter/material.dart';

class RadialPeriodData {
  RadialPeriodData(
    this.label,
    this.value,
    this.color,
    this.radiusValue,
    this.maxMinutes,
    this.startHour,
    this.endHour,
  );

  final String label;
  final double value;
  final Color color;
  final String radiusValue;
  final double maxMinutes;
  final int startHour;
  final int endHour;
}
