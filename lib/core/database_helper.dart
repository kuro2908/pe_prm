import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    _db ??= await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'shopping.db');
    return openDatabase(path, version: 6, onCreate: _onCreate, onUpgrade: _onUpgrade);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        orig_price REAL NOT NULL,
        image_url TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE cart_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL REFERENCES products(id),
        quantity INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.insert('products', {
      'name': 'iPhone 36',
      'price': 900.0,
      'orig_price': 1100.0,
      'image_url': 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15-plus_1__1.png',
    });
    await db.insert('products', {
      'name': 'Samsung S36',
      'price': 750.0,
      'orig_price': 950.0,
      'image_url': 'https://cdn.tgdd.vn/Products/Images/42/319665/samsung-galaxy-s24-256gb-5g-thumb-600x600.jpg',
    });
    await db.insert('products', {
      'name': 'Pixel 18',
      'price': 699.0,
      'orig_price': 849.0,
      'image_url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-estan9jp-uRrEnUXlbELsY9YqhTV3ErQLQ&s',
    });

    await db.insert('cart_items', {'product_id': 1, 'quantity': 1});
    await db.insert('cart_items', {'product_id': 2, 'quantity': 1});
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    await db.delete('products');
    await db.delete('cart_items');
    await db.rawUpdate('DELETE FROM sqlite_sequence WHERE name IN (?, ?)',
        ['products', 'cart_items']);

    await db.insert('products', {
      'name': 'iPhone 36',
      'price': 900.0,
      'orig_price': 1100.0,
      'image_url': 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/i/p/iphone-15-plus_1__1.png',
    });
    await db.insert('products', {
      'name': 'Samsung S36',
      'price': 750.0,
      'orig_price': 950.0,
      'image_url': 'https://cdn.tgdd.vn/Products/Images/42/319665/samsung-galaxy-s24-256gb-5g-thumb-600x600.jpg',
    });
    await db.insert('products', {
      'name': 'Pixel 18',
      'price': 699.0,
      'orig_price': 849.0,
      'image_url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-estan9jp-uRrEnUXlbELsY9YqhTV3ErQLQ&s',
    });

    await db.insert('cart_items', {'product_id': 1, 'quantity': 1});
    await db.insert('cart_items', {'product_id': 2, 'quantity': 1});
  }
}
