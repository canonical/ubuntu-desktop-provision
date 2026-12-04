import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

final welcomeModelProvider = Provider(
  (ref) => WelcomeModel(getService<ProductService>()),
);

class WelcomeModel extends ChangeNotifier {
  WelcomeModel(this._product);

  final ProductService _product;

  bool _introPlayed = false;

  Future<bool> init() async => true;

  bool get introPlayed => _introPlayed;

  void markIntroPlayed() {
    _introPlayed = true;
    notifyListeners();
  }

  ProductInfo get productInfo => _product.getProductInfo();
}
