import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

typedef AppearanceState = ({
  AppearanceStyle style,
  AppearanceAccent accent,
  bool hasOledDisplay,
});

final appearanceModelProvider =
    NotifierProvider<AppearanceModel, AppearanceState>(
  AppearanceModel.new,
);

class AppearanceModel extends Notifier<AppearanceState> {
  StreamSubscription<AppearanceSettings>? _settingsSubscription;

  @override
  AppearanceState build() {
    unawaited(_settingsSubscription?.cancel());
    final service = getService<AppearanceService>();
    if (service is AppearanceChangeSource) {
      _settingsSubscription =
          (service as AppearanceChangeSource).appearanceChanged.listen(
                _applySettings,
              );
    }
    ref.onDispose(() => unawaited(_settingsSubscription?.cancel()));
    return (
      style: AppearanceStyle.defaultStyle,
      accent: AppearanceAccent.orange,
      hasOledDisplay: false,
    );
  }

  void _applySettings(AppearanceSettings settings) {
    state = (
      style: settings.style,
      accent: _parseAccent(settings.accent),
      hasOledDisplay: state.hasOledDisplay,
    );
  }

  Future<bool> init() async {
    final service = getService<AppearanceService>();
    final accent = await service.getAccent();
    final style = await service.getStyle();
    final hasOledDisplay = await getService<DisplayService>().hasOledDisplay();
    state = (
      style: style,
      accent: _parseAccent(accent),
      hasOledDisplay: hasOledDisplay,
    );
    return true;
  }

  Future<void> setStyle(AppearanceStyle style) async {
    state = (
      style: style,
      accent: state.accent,
      hasOledDisplay: state.hasOledDisplay,
    );
    await getService<AppearanceService>().setStyle(style);
  }

  Future<void> setAccent(AppearanceAccent accent) async {
    state = (
      style: state.style,
      accent: accent,
      hasOledDisplay: state.hasOledDisplay,
    );
    await getService<AppearanceService>().setAccent(accent.name);
  }

  AppearanceAccent _parseAccent(String? name) {
    return AppearanceAccent.values.firstWhere(
      (accent) => accent.name == name,
      orElse: () => AppearanceAccent.orange,
    );
  }
}
