import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

typedef WelcomeState = ({bool introPlayed, ProductInfo productInfo});

final welcomeModelProvider = NotifierProvider<WelcomeModel, WelcomeState>(
  WelcomeModel.new,
);

class WelcomeModel extends Notifier<WelcomeState> {
  @override
  WelcomeState build() => (
        introPlayed: false,
        productInfo: getService<ProductService>().getProductInfo(),
      );

  Future<bool> init() async => true;

  void markIntroPlayed() {
    state = (introPlayed: true, productInfo: state.productInfo);
  }
}
