import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_init/services.dart';
import 'package:yaru/yaru.dart';

typedef AppearanceState = ({AppearanceStyle style, YaruVariant accent});

final appearanceModelProvider =
    NotifierProvider<AppearanceModel, AppearanceState>(
  AppearanceModel.new,
);

class AppearanceModel extends Notifier<AppearanceState> {
  @override
  AppearanceState build() => (
        style: AppearanceStyle.defaultStyle,
        accent: YaruVariant.orange,
      );

  Future<bool> init() async => true;

  Future<void> setStyle(AppearanceStyle style) async {
    state = (style: style, accent: state.accent);
  }

  Future<void> setAccent(YaruVariant accent) async {
    state = (style: state.style, accent: accent);
  }
}

extension AppearanceStyleX on AppearanceStyle {
  Brightness get brightness => switch (this) {
        AppearanceStyle.defaultStyle => Brightness.light,
        AppearanceStyle.dark => Brightness.dark,
      };
}
