class Product {
  final int id;
  final String name;
  final double price;
  final double origPrice;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.origPrice,
    required this.imageUrl,
  });

  factory Product.fromMap(Map<String, dynamic> map) => Product(
        id: map['id'] as int,
        name: map['name'] as String,
        price: (map['price'] as num).toDouble(),
        origPrice: (map['orig_price'] as num).toDouble(),
        imageUrl: map['image_url'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'price': price,
        'orig_price': origPrice,
        'image_url': imageUrl,
      };
}
