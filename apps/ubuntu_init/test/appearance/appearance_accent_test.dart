import 'package:flutter_test/flutter_test.dart';
import 'package:ubuntu_init/pages/appearance/appearance_accent.dart';
import 'package:yaru/yaru.dart';

void main() {
  test('presentation maps GNOME swatches and Yaru previews', () {
    expect(AppearanceAccent.green.variant, YaruVariant.adwaitaGreen);
    expect(AppearanceAccent.teal.variant, YaruVariant.adwaitaTeal);
    expect(AppearanceAccent.slate.variant, YaruVariant.adwaitaSlate);
    expect(AppearanceAccent.pink.variant, YaruVariant.magenta);
    expect(AppearanceAccent.brown.variant, YaruVariant.wartyBrown);

    expect(AppearanceAccent.green.previewVariant, YaruVariant.olive);
    expect(AppearanceAccent.teal.previewVariant, YaruVariant.prussianGreen);
    expect(AppearanceAccent.slate.previewVariant, YaruVariant.sage);
  });
}
