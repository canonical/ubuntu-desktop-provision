import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';

import 'test_welcome.dart';

void main() {
  test('init', () async {
    final service = MockProductService();
    final model = WelcomeModel(service);
    expect(await model.init(), isTrue);
  });

  test('product info', () async {
    final service = MockProductService();
    const product = ProductInfo(name: 'Ubuntu', version: '24.04 LTS');
    when(service.getProductInfo()).thenReturn(product);

    final model = WelcomeModel(service);
    expect(model.productInfo, product);
  });

  test('mark intro played', () {
    final service = MockProductService();
    final model = WelcomeModel(service);

    expect(model.introPlayed, isFalse);
    model.markIntroPlayed();
    expect(model.introPlayed, isTrue);
  });
}
