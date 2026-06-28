import 'package:flutter/material.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/analytics/data/models/video_sort_option.dart';

class VideoSortUi extends StatelessWidget {
  final VideoSortOption currentOption;
  final ValueChanged<VideoSortOption> onOptionChanged;

  const VideoSortUi({
    super.key,
    required this.currentOption,
    required this.onOptionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Row(
          children: VideoSortOption.values.map((option) {
            final isSelected = option == currentOption;
            return Padding(
              padding: const EdgeInsets.only(right: 6.0),
              child: ChoiceChip(
                avatar: Icon(
                  option.icon,
                  size: 14,
                  color: isSelected
                      ? AppColors.azureMist
                      : AppColors.icyBlue.withValues(alpha: 0.8),
                ),
                label: Text(
                  option.label,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.azureMist
                        : AppColors.icyBlue.withValues(alpha: 0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                selected: isSelected,
                selectedColor: AppColors.strongCyan,

                backgroundColor: AppColors.inkBlack.withValues(alpha: 0.5),

                showCheckmark: false,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                  horizontal: -2,
                  vertical: -2,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide.none,
                ),
                onSelected: (selected) {
                  if (selected) onOptionChanged(option);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
