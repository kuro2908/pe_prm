import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/database_helper.dart';
import 'repositories/cart_repository.dart';
import 'services/cart_service.dart';
import 'view_models/cart_view_model.dart';
import 'views/main_scaffold.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dbHelper = DatabaseHelper();
    final cartService = CartService(dbHelper);
    final cartRepository = CartRepository(cartService);

    return ChangeNotifierProvider(
      create: (_) => CartViewModel(cartRepository)..loadCart(),
      child: MaterialApp(
        title: 'Shopping Cart',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const MainScaffold(),
      ),
    );
  }
}
