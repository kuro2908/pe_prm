import 'product.dart';

class CartItem {
  final int id;
  final Product product;
  final int quantity;

  const CartItem({
    required this.id,
    required this.product,
    required this.quantity,
  });

  double get lineTotal => product.price * quantity;
}
