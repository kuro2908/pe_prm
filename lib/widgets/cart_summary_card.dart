import 'package:flutter/material.dart';
import '../states/cart_state.dart';
import '../view_models/cart_view_model.dart';

class CartSummaryCard extends StatelessWidget {
  final CartLoaded state;
  final CartViewModel viewModel;

  const CartSummaryCard({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _row('Subtotal', '\$${state.subtotal.toStringAsFixed(2)}'),
            _row(
              'Discount (10%)',
              '-\$${state.discount.toStringAsFixed(2)}',
              isDiscount: true,
            ),
            const Divider(),
            _row('Total', '\$${state.total.toStringAsFixed(2)}', isBold: true),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => viewModel.checkout(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Checkout', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool isBold = false, bool isDiscount = false}) {
    final style = TextStyle(
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      color: isDiscount ? Colors.red : null,
      fontSize: isBold ? 16 : 14,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
