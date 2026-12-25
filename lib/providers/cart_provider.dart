import 'package:flutter/foundation.dart';
import '../models/service_model.dart';

class CartItem {
  CartItem({
    required this.service,
    this.quantity = 1,
  });

  final EyelashService service;
  int quantity;

  int get subtotal => service.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItems => _items.fold(0, (total, item) => total + item.quantity);

  int get totalPrice => _items.fold(0, (total, item) => total + item.subtotal);

  bool containsService(String serviceId) {
    return _items.any((item) => item.service.id == serviceId);
  }

  void addService(EyelashService service) {
    final index = _items.indexWhere(
      (item) => item.service.id == service.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(service: service));
    }

    notifyListeners();
  }

  void increaseQuantity(String serviceId) {
    final index = _items.indexWhere(
      (item) => item.service.id == serviceId,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String serviceId) {
    final index = _items.indexWhere(
      (item) => item.service.id == serviceId,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }

      notifyListeners();
    }
  }

  void removeService(String serviceId) {
    _items.removeWhere(
      (item) => item.service.id == serviceId,
    );

    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
