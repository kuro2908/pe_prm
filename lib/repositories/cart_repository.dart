import '../models/cart_item.dart';
import '../services/cart_service.dart';

class CartRepository {
  final CartService _cartService;

  CartRepository(this._cartService);

  Future<List<CartItem>> getCartItems() => _cartService.getCartItems();

  Future<void> updateQuantity(int cartItemId, int quantity) =>
      _cartService.updateQuantity(cartItemId, quantity);

  Future<void> removeItem(int cartItemId) => _cartService.removeItem(cartItemId);

  Future<void> clearCart() => _cartService.clearCart();
}
