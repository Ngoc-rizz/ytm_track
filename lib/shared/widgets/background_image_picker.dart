import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/settings/presentation/providers/settings_provider.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class BackgroundImagePicker extends ConsumerWidget {
  const BackgroundImagePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingProvider);
    final notifier = ref.read(settingProvider.notifier);
    final hasImage = settings.backgroundImagePath != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Background image',
            style: TextStyle(color: AppColors.azureMist),
          ),
          subtitle: Text(
            hasImage ? 'Change image' : 'Select image',
            style: TextStyle(color: AppColors.icyBlue, fontSize: 12),
          ),
          trailing: const Icon(Icons.image, color: AppColors.strongCyan),
          onTap: () => notifier.pickBgImage(),
        ),

        if (hasImage) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.opacity, size: 16, color: AppColors.icyBlue),
              const SizedBox(width: 8),
              const Text(
                'Opacity',
                style: TextStyle(color: AppColors.azureMist, fontSize: 13),
              ),
              const Spacer(),
              Text(
                '${(settings.backgroundOpacity * 100).round()}%',
                style: const TextStyle(color: AppColors.icyBlue, fontSize: 13),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.strongCyan,
              inactiveTrackColor: AppColors.cardSurface,
              thumbColor: AppColors.strongCyan,
              overlayColor: AppColors.strongCyan.withValues(alpha: 0.2),
            ),
            child: Slider(
              value: settings.backgroundOpacity,
              min: 0.0,
              max: 1.0,
              onChanged: (value) => notifier.setOpacityPreview(value),
              onChangeEnd: (value) => notifier.saveOpacityToPrefs(value),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => notifier.clearBgImage(),
              icon: const Icon(Icons.close, size: 16, color: Colors.redAccent),
              label: const Text(
                'Delete background',
                style: TextStyle(color: Colors.redAccent, fontSize: 13),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
