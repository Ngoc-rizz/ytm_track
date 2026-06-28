import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ytm_tracker/features/settings/presentation/providers/states/settings_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

final settingProvider = StateNotifierProvider<SettingNotifier, SettingsState>((
  ref,
) {
  return SettingNotifier();
});

class SettingNotifier extends StateNotifier<SettingsState> {
  SettingNotifier() : super(const SettingsState()) {
    _loadSettings();
  }

  static const _bgImageKey = 'background_image_path';
  static const _bgOpacityKey = 'background_opacity';
  static const _fontKey = 'font_family';

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final path = prefs.getString(_bgImageKey);
    final opacity = prefs.getDouble(_bgOpacityKey) ?? 0.25;
    final fontFamily = prefs.getString(_fontKey) ?? 'System';

    if (path != null && await File(path).exists()) {
      state = SettingsState(
        backgroundImagePath: path,
        backgroundOpacity: opacity,
        fontFamily: fontFamily,
      );
    } else {
      state = SettingsState(backgroundOpacity: opacity, fontFamily: fontFamily);
    }
  }

  Future<void> pickBgImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final fileName = 'bg_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final saveImage = await File(picked.path).copy('${appDir.path}/$fileName');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bgImageKey, saveImage.path);
    state = state.copyWith(backgroundImagePath: saveImage.path);
  }

  Future<void> clearBgImage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bgImageKey);
    state = state.copyWith(clearBackgroundImage: true);
  }

  void setOpacityPreview(double opacity) {
    state = state.copyWith(backgroundOpacity: opacity);
  }

  Future<void> saveOpacityToPrefs(double opacity) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_bgOpacityKey, opacity);
  }

  Future<void> setFontFamily(String? font) async {
    final prefs = await SharedPreferences.getInstance();

    if (font == null || font == 'System') {
      await prefs.remove(_fontKey);
      state = state.copyWith(fontFamily: 'System');
    } else {
      await prefs.setString(_fontKey, font);
      state = state.copyWith(fontFamily: font);
    }
  }
}
