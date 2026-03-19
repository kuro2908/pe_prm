import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../states/cart_state.dart';
import '../view_models/cart_view_model.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/cart_summary_card.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Cart'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: Consumer<CartViewModel>(
        builder: (context, vm, _) {
          final state = vm.state;
          if (state is CartLoading || state is CartInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CartError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          if (state is CartLoaded && state.items.isEmpty) {
            return const Center(
              child: Text('Giỏ hàng trống', style: TextStyle(fontSize: 18)),
            );
          }
          if (state is CartLoaded) {
            return _buildCartContent(context, vm, state);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCartContent(BuildContext context, CartViewModel vm, CartLoaded state) {
    return Column(
      children: [
        Expanded(
          child: OrientationBuilder(
            builder: (context, orientation) {
              final crossAxisCount = orientation == Orientation.portrait ? 1 : 2;
              return GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: 3.5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: state.items.length,
                itemBuilder: (_, index) => CartItemTile(
                  cartItem: state.items[index],
                  viewModel: vm,
                ),
              );
            },
          ),
        ),
        CartSummaryCard(state: state, viewModel: vm),
      ],
    );
  }
}
