import 'package:flutter/foundation.dart';
import '../repositories/cart_repository.dart';
import '../states/cart_state.dart';

class CartViewModel extends ChangeNotifier {
  final CartRepository _repository;
  CartState _state = CartInitial();

  CartViewModel(this._repository);

  CartState get state => _state;

  Future<void> loadCart() async {
    _state = CartLoading();
    notifyListeners();
    try {
      final items = await _repository.getCartItems();
      _state = CartLoaded(items);
    } catch (e) {
      _state = CartError(e.toString());
    }
    notifyListeners();
  }

  Future<void> increment(int cartItemId, int currentQuantity) async {
    await _repository.updateQuantity(cartItemId, currentQuantity + 1);
    await loadCart();
  }

  Future<void> decrement(int cartItemId, int currentQuantity) async {
    if (currentQuantity <= 1) {
      await _repository.removeItem(cartItemId);
    } else {
      await _repository.updateQuantity(cartItemId, currentQuantity - 1);
    }
    await loadCart();
  }

  Future<void> removeItem(int cartItemId) async {
    await _repository.removeItem(cartItemId);
    await loadCart();
  }

  Future<void> checkout() async {
    await _repository.clearCart();
    await loadCart();
  }
}
