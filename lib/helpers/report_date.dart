import 'package:flutter/material.dart';

DateTimeRange getRangeByType(String type) {
  final now = DateTime.now();

  switch (type) {
    case 'weekly':
      return DateTimeRange(
        start: now.subtract(const Duration(days: 7)),
        end: now,
      );
    case 'monthly':
      return DateTimeRange(
        start: DateTime(now.year, now.month, 1),
        end: now,
      );
    case 'yearly':
      return DateTimeRange(
        start: DateTime(now.year, 1, 1),
        end: now,
      );
    default:
      return DateTimeRange(start: now, end: now);
  }
}
