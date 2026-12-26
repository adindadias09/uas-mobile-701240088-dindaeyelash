import 'package:flutter_test/flutter_test.dart';

import 'package:dinda_eyelash/models/service_model.dart';
import 'package:dinda_eyelash/providers/cart_provider.dart';

void main() {
  test('keranjang menghitung jumlah item dan total harga', () {
    const classic = EyelashService(
      id: 'svc1',
      name: 'Classic',
      description: 'Natural',
      price: 50000,
    );
    final cart = CartProvider();

    cart.addService(classic);
    cart.addService(classic);
    expect(cart.totalItems, 2);
    expect(cart.totalPrice, 100000);

    cart.decreaseQuantity('svc1');
    expect(cart.totalPrice, 50000);

    cart.removeService('svc1');
    expect(cart.items, isEmpty);
  });
}
