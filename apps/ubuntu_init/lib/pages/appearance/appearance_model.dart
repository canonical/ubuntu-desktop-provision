import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/services.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

typedef AppearanceState = ({AppearanceStyle style, AppearanceAccent accent});

final appearanceModelProvider =
    NotifierProvider<AppearanceModel, AppearanceState>(
  AppearanceModel.new,
);

class AppearanceModel extends Notifier<AppearanceState> {
  @override
  AppearanceState build() => (
        style: AppearanceStyle.defaultStyle,
        accent: AppearanceAccent.orange,
      );

  Future<bool> init() async {
    final service = getService<AppearanceService>();
    final accent = await service.getAccent();
    final style = await service.getStyle();
    state = (style: style, accent: _parseAccent(accent));
    return true;
  }

  Future<void> setStyle(AppearanceStyle style) async {
    state = (style: style, accent: state.accent);
    await getService<AppearanceService>().setStyle(style);
  }

  Future<void> setAccent(AppearanceAccent accent) async {
    state = (style: state.style, accent: accent);
    await getService<AppearanceService>().setAccent(accent.name);
  }

  AppearanceAccent _parseAccent(String? name) {
    return AppearanceAccent.values.firstWhere(
      (accent) => accent.name == name,
      orElse: () => AppearanceAccent.orange,
    );
  }
}

extension AppearanceStyleX on AppearanceStyle {
  Brightness get brightness => switch (this) {
        AppearanceStyle.defaultStyle => Brightness.light,
        AppearanceStyle.dark => Brightness.dark,
      };
}
