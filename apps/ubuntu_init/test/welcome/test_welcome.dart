import 'package:flutter_riverpod/misc.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';

export '../test_utils.dart';

Override buildWelcomeModel({
  ProductInfo? productInfo,
  bool introPlayed = false,
  Exception? error,
}) {
  if (error != null) {
    return welcomeModelProvider.overrideWith(() => _ErrorWelcomeModel(error));
  }
  return welcomeModelProvider.overrideWithBuild(
    (ref, notifier) => (
      introPlayed: introPlayed,
      productInfo: productInfo ?? const ProductInfo(name: 'Ubuntu'),
    ),
  );
}

class _ErrorWelcomeModel extends WelcomeModel {
  _ErrorWelcomeModel(this.error);

  final Exception error;

  @override
  WelcomeState build() => (
        introPlayed: false,
        productInfo: const ProductInfo(name: 'Ubuntu'),
      );

  @override
  Future<bool> init() async => throw error;
}
