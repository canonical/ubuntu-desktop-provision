import 'package:flutter_riverpod/misc.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:ubuntu_init/pages/appearance/appearance_model.dart';
import 'package:ubuntu_init/services.dart';

export '../test_utils.dart';

Override buildAppearanceModel({
  AppearanceStyle style = AppearanceStyle.defaultStyle,
  AppearanceAccent accent = AppearanceAccent.orange,
}) {
  return appearanceModelProvider.overrideWith(
    () => _TestAppearanceModel(style: style, accent: accent),
  );
}

class _TestAppearanceModel extends AppearanceModel {
  _TestAppearanceModel({
    required this.style,
    required this.accent,
  });

  final AppearanceStyle style;
  final AppearanceAccent accent;

  @override
  AppearanceState build() => (style: style, accent: accent);

  @override
  Future<bool> init() async => true;

  @override
  Future<void> setStyle(AppearanceStyle style) async {
    state = (style: style, accent: state.accent);
  }

  @override
  Future<void> setAccent(AppearanceAccent accent) async {
    state = (style: state.style, accent: accent);
  }
}
