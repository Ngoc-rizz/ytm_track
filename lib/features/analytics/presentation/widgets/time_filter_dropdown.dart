import 'package:flutter/material.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class TimeFilterDropdown extends StatelessWidget {
  const TimeFilterDropdown({
    super.key,
    this.initialPeriod = 'week',
    this.onChanged,
  });

  final String initialPeriod;
  final ValueChanged<String>? onChanged;

  static const List<String> _tabs = [
    'day',
    'week',
    'month',
    'year',
    'lifetime',
  ];

  @override
  Widget build(BuildContext context) {
    final currentLabel =
        initialPeriod[0].toUpperCase() + initialPeriod.substring(1);

    return PopupMenuButton<String>(
      onSelected: (String newValue) {
        onChanged?.call(newValue);
      },
      offset: const Offset(0, -210),

      color: AppColors.cardSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: AppColors.azureMist.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      itemBuilder: (BuildContext context) {
        return _tabs.map((String value) {
          final isSelected = value == initialPeriod;
          return PopupMenuItem<String>(
            value: value,
            height: 38,
            child: Text(
              value[0].toUpperCase() + value.substring(1),
              style: TextStyle(
                color: isSelected ? AppColors.strongCyan : AppColors.azureMist,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.cardSurface.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColors.azureMist.withValues(alpha: 0.08),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currentLabel,
              style: const TextStyle(
                color: AppColors.azureMist,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.arrow_drop_up,
              color: AppColors.strongCyan,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
