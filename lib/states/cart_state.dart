import '../models/cart_item.dart';

sealed class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;

  CartLoaded(this.items);

  double get subtotal => items.fold(0, (sum, item) => sum + item.lineTotal);
  double get discount => subtotal * 0.1;
  double get total => subtotal - discount;
  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}
