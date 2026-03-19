import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../states/cart_state.dart';
import '../view_models/cart_view_model.dart';
import 'home_view.dart';
import 'product_detail_view.dart';
import 'cart_view.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          HomeView(),
          ProductDetailView(),
          CartView(),
        ],
      ),
      bottomNavigationBar: Consumer<CartViewModel>(
        builder: (context, vm, _) {
          final badgeCount = vm.state is CartLoaded
              ? (vm.state as CartLoaded).totalItemCount
              : 0;
          return BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.info_outlined),
                activeIcon: Icon(Icons.info),
                label: 'Product',
              ),
              BottomNavigationBarItem(
                icon: badgeCount > 0
                    ? Badge.count(
                        count: badgeCount,
                        child: const Icon(Icons.shopping_cart_outlined),
                      )
                    : const Icon(Icons.shopping_cart_outlined),
                activeIcon: badgeCount > 0
                    ? Badge.count(
                        count: badgeCount,
                        child: const Icon(Icons.shopping_cart),
                      )
                    : const Icon(Icons.shopping_cart),
                label: 'Cart',
              ),
            ],
          );
        },
      ),
    );
  }
}
