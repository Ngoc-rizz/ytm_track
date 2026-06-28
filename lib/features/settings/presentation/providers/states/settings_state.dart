class SettingsState {
  final String? backgroundImagePath;
  final double backgroundOpacity;
  final String fontFamily;

  const SettingsState({
    this.backgroundImagePath,
    this.backgroundOpacity = 0.25,
    this.fontFamily = 'System',
  });

  SettingsState copyWith({
    String? backgroundImagePath,
    double? backgroundOpacity,
    String? fontFamily,
    bool clearBackgroundImage = false,
  }) {
    return SettingsState(
      backgroundImagePath: clearBackgroundImage
          ? null
          : (backgroundImagePath ?? this.backgroundImagePath),
      backgroundOpacity: backgroundOpacity ?? this.backgroundOpacity,
      fontFamily: fontFamily ?? this.fontFamily,
    );
  }
}
