import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/settings/presentation/providers/settings_provider.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';

class AppBackgroundWrapper extends ConsumerWidget {
  const AppBackgroundWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingProvider);
    final bgPath = settings.backgroundImagePath;
    if (bgPath == null) {
      return Material(
        color: AppColors.inkBlack,
        child: child,
      );
    }

    return Stack(
      children: [
        Container(color: AppColors.inkBlack),
        Positioned.fill(
          child: Opacity(
            opacity: settings.backgroundOpacity,
            child: Image.file(
              File(bgPath),
              fit: BoxFit.cover,
              cacheWidth: 1080,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        ),
        Material(
          type: MaterialType.transparency,
          child: child
        )
      ],
    );
  }
}
