import 'package:flutter_riverpod/misc.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';

export '../test_utils.dart';

Override buildWelcomeModel({
  ProductInfo? productInfo,
  bool introPlayed = false,
}) {
  return welcomeModelProvider.overrideWithBuild(
    (ref, notifier) => (
      introPlayed: introPlayed,
      productInfo: productInfo ?? const ProductInfo(name: 'Ubuntu'),
    ),
  );
}
