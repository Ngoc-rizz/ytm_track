import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ytm_tracker/core/theme/app_colors.dart';
import 'package:ytm_tracker/features/settings/presentation/providers/settings_provider.dart';
import 'package:ytm_tracker/shared/widgets/background_image_picker.dart';
import 'package:ytm_tracker/features/settings/presentation/widgets/settings_section_title.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  static const List<String> _availableFonts = [
    'Roboto',
    'Inter',
    'Montserrat',
    'JetBrains Mono',
    'System',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingProvider);
    final notifier = ref.read(settingProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SettingsSectionTitle(title: 'UI Settings'),
          const Card(
            color: AppColors.cardSurface,
            elevation: 0,
            margin: EdgeInsets.only(bottom: 24),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: BackgroundImagePicker(),
            ),
          ),

          const SettingsSectionTitle(title: 'Typography'),
          Card(
            color: AppColors.cardSurface,
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'System Font',
                    style: TextStyle(color: AppColors.azureMist, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Change the display font of the application',
                    style: TextStyle(color: AppColors.icyBlue, fontSize: 12),
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.inkBlack.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.cardSurface,
                        width: 1,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: settings.fontFamily,
                        isExpanded: true,
                        dropdownColor: AppColors.cardSurface,
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          color: AppColors.strongCyan,
                        ),
                        items: _availableFonts.map((String font) {
                          return DropdownMenuItem<String>(
                            value: font,
                            child: Text(
                              font,
                              style: font == 'System'
                                  ? const TextStyle(color: AppColors.azureMist)
                                  : GoogleFonts.getFont(
                                      font,
                                      textStyle: const TextStyle(
                                        color: AppColors.azureMist,
                                      ),
                                    ),
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newFont) {
                          if (newFont != null) {
                            notifier.setFontFamily(
                              newFont == 'System' ? null : newFont,
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
