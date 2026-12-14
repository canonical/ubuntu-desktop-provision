import 'package:flutter_riverpod/misc.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_model.dart';
import 'package:ubuntu_init/services.dart';

export '../test_utils.dart';

Override buildAppearanceModel({
  AppearanceStyle style = AppearanceStyle.defaultStyle,
  AppearanceAccent accent = AppearanceAccent.orange,
  bool hasOledDisplay = false,
}) {
  return appearanceModelProvider.overrideWith(
    () => _TestAppearanceModel(
      style: style,
      accent: accent,
      hasOledDisplay: hasOledDisplay,
    ),
  );
}

class _TestAppearanceModel extends AppearanceModel {
  _TestAppearanceModel({
    required this.style,
    required this.accent,
    required this.hasOledDisplay,
  });

  final AppearanceStyle style;
  final AppearanceAccent accent;
  final bool hasOledDisplay;

  @override
  AppearanceState build() => (
        style: style,
        accent: accent,
        hasOledDisplay: hasOledDisplay,
      );

  @override
  Future<bool> init() async => true;

  @override
  Future<void> setStyle(AppearanceStyle style) async {
    state = (
      style: style,
      accent: state.accent,
      hasOledDisplay: state.hasOledDisplay,
    );
  }

  @override
  Future<void> setAccent(AppearanceAccent accent) async {
    state = (
      style: state.style,
      accent: accent,
      hasOledDisplay: state.hasOledDisplay,
    );
  }
}
