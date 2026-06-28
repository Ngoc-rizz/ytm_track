import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class TimeNavigator extends StatelessWidget {
  const TimeNavigator({
    super.key,
    required this.currentPeriod,
    required this.focusedDate,
    required this.onDateChanged,
  });

  final String currentPeriod;
  final DateTime focusedDate;
  final ValueChanged<DateTime> onDateChanged;

  bool get _isLifetime => currentPeriod == 'lifetime';

  bool _isCurrentOrFuture() {
    final now = DateTime.now();
    return switch (currentPeriod) {
      'day' => _isSameDay(focusedDate, now) || focusedDate.isAfter(now),
      'week' => _isSameWeek(focusedDate, now) || focusedDate.isAfter(now),
      'month' =>
        (focusedDate.year == now.year && focusedDate.month == now.month) ||
            focusedDate.isAfter(now),
      'year' => focusedDate.year >= now.year,
      _ => true,
    };
  }

  String _getDynamicText() {
    final now = DateTime.now();
    return switch (currentPeriod) {
      'day' =>
        _isSameDay(focusedDate, now)
            ? 'Today'
            : DateFormat('d MMMM').format(focusedDate),
      'week' => _weekRangeText(),
      'month' => DateFormat('MMMM yyyy').format(focusedDate),
      'year' => DateFormat('yyyy').format(focusedDate),
      _ => 'All Time',
    };
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isSameWeek(DateTime a, DateTime b) {
    final startA = a.subtract(Duration(days: a.weekday - 1));
    final startB = b.subtract(Duration(days: b.weekday - 1));
    return _isSameDay(startA, startB);
  }

  String _weekRangeText() {
    final start = focusedDate.subtract(Duration(days: focusedDate.weekday - 1));
    final end = start.add(const Duration(days: 6));
    return '${DateFormat('d').format(start)} — ${DateFormat('d MMMM').format(end)}';
  }

  void _navigateTime(int direction) {
    if (_isLifetime) return;

    if (direction > 0 && _isCurrentOrFuture()) return;

    final newDate = switch (currentPeriod) {
      'day' => focusedDate.add(Duration(days: direction)),
      'week' => focusedDate.add(Duration(days: 7 * direction)),
      'month' => DateTime(focusedDate.year, focusedDate.month + direction, 1),
      'year' => DateTime(focusedDate.year + direction, 1, 1),
      _ => null,
    };

    if (newDate != null) onDateChanged(newDate);
  }

  Future<void> _selectDateFromCalendar(BuildContext context) async {
    if (_isLifetime) return;
    final picked = await showDatePicker(
      context: context,
      initialDate: focusedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.strongCyan,
            onPrimary: AppColors.inkBlack,
            surface: AppColors.cardSurface,
            onSurface: AppColors.azureMist,
          ),
          dialogTheme: const DialogThemeData(
            backgroundColor: AppColors.inkBlack,
          ),
        ),
        child: child!,
      ),
    );

    if (picked != null && picked != focusedDate) onDateChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final hideForwardArrow = _isCurrentOrFuture();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => _navigateTime(-1),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 14,
              color: AppColors.icyBlue,
            ),
          ),
          GestureDetector(
            onTap: () => _selectDateFromCalendar(context),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 6.0,
              ),
              decoration: BoxDecoration(
                color: AppColors.cardSurface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _getDynamicText(),
                    style: const TextStyle(
                      color: AppColors.azureMist,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(width: 6),
                  if (!_isLifetime)
                    const Icon(
                      Icons.calendar_month,
                      size: 16,
                      color: AppColors.strongCyan,
                    ),
                ],
              ),
            ),
          ),

          IgnorePointer(
            ignoring: hideForwardArrow,
            child: Opacity(
              opacity: hideForwardArrow ? 0.0 : 1.0,
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () => _navigateTime(1),
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.icyBlue,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
