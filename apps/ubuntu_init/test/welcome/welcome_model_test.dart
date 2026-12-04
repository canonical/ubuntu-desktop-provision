import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_init/pages/welcome/welcome_model.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

import 'test_welcome.dart';

void main() {
  const defaultProduct = ProductInfo(name: 'Ubuntu', version: '24.04 LTS');

  void registerProductService([ProductInfo? product]) {
    final service = MockProductService();
    when(service.getProductInfo()).thenReturn(product ?? defaultProduct);
    registerMockService<ProductService>(service);
  }

  test('init', () async {
    registerProductService();
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(await container.read(welcomeModelProvider.notifier).init(), isTrue);
  });

  test('product info', () {
    const product = ProductInfo(name: 'Ubuntu', version: '28.04');
    registerProductService(product);
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(welcomeModelProvider).productInfo, product);
  });

  test('mark intro played', () {
    registerProductService();
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(welcomeModelProvider).introPlayed, isFalse);
    container.read(welcomeModelProvider.notifier).markIntroPlayed();
    expect(container.read(welcomeModelProvider).introPlayed, isTrue);
  });
}
