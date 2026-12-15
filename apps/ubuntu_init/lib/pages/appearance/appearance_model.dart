import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meta/meta.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

@immutable
class AppearanceState {
  const AppearanceState({
    required this.style,
    required this.accent,
    required this.hasOledDisplay,
  });

  final AppearanceStyle style;
  final AppearanceAccent accent;
  final bool hasOledDisplay;

  AppearanceState copyWith({
    AppearanceStyle? style,
    AppearanceAccent? accent,
    bool? hasOledDisplay,
  }) {
    return AppearanceState(
      style: style ?? this.style,
      accent: accent ?? this.accent,
      hasOledDisplay: hasOledDisplay ?? this.hasOledDisplay,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppearanceState &&
            other.style == style &&
            other.accent == accent &&
            other.hasOledDisplay == hasOledDisplay;
  }

  @override
  int get hashCode => Object.hash(style, accent, hasOledDisplay);
}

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
    if (service case final AppearanceChangeSource source) {
      _settingsSubscription = source.appearanceChanged.listen(
        _applySettings,
      );
    }
    ref.onDispose(() => unawaited(_settingsSubscription?.cancel()));
    return const AppearanceState(
      style: AppearanceStyle.defaultStyle,
      accent: AppearanceAccent.orange,
      hasOledDisplay: false,
    );
  }

  void _applySettings(AppearanceSettings settings) {
    state = state.copyWith(
      style: settings.style,
      accent: _parseAccent(settings.accent),
    );
  }

  Future<bool> init() async {
    final service = getService<AppearanceService>();
    final accent = await service.getAccent();
    final style = await service.getStyle();
    final hasOledDisplay = await getService<DisplayService>().hasOledDisplay();
    state = state.copyWith(
      style: style,
      accent: _parseAccent(accent),
      hasOledDisplay: hasOledDisplay,
    );
    return true;
  }

  Future<void> setStyle(AppearanceStyle style) async {
    state = state.copyWith(style: style);
    await getService<AppearanceService>().setStyle(style);
  }

  Future<void> setAccent(AppearanceAccent accent) async {
    state = state.copyWith(accent: accent);
    await getService<AppearanceService>().setAccent(accent.name);
  }

  AppearanceAccent _parseAccent(String? name) {
    return AppearanceAccent.values.firstWhere(
      (accent) => accent.name == name,
      orElse: () => AppearanceAccent.orange,
    );
  }
}
