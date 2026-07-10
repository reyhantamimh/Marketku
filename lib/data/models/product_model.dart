// models/product_model.dart
class ProductModel {
  final int? id;
  final String name;
  final int price;
  final int stock;
  final String? image;
  final DateTime createdAt;
  final int quantity; // untuk keperluan cashier
  final double discount; // discount dalam persen (0-100)

  ProductModel({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.image,
    DateTime? createdAt,
    this.quantity = 0,
    this.discount = 0.0,
  }) : createdAt = createdAt ?? DateTime.now();

  // Hitung harga setelah discount
  int get discountedPrice {
    if (discount <= 0) return price;
    return (price * (1 - discount / 100)).round();
  }

  // Hitung jumlah discount dalam rupiah
  int get discountAmount {
    return price - discountedPrice;
  }

  // Check apakah ada discount
  bool get hasDiscount {
    return discount > 0;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'image': image,
      'created_at': createdAt.toIso8601String(),
      'discount': discount,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'],
      name: map['name'] ?? '',
      price: map['price'] ?? 0,
      stock: map['stock'] ?? 0,
      image: map['image'],
      createdAt:
          DateTime.parse(map['created_at'] ?? DateTime.now().toIso8601String()),
      discount: (map['discount'] ?? 0.0).toDouble(),
    );
  }

  // Convert to Map for cashier use (with quantity)
  Map<String, dynamic> toCashierMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'image': image ?? 'assets/images/default_product.png',
      'quantity': quantity,
      'discount': discount,
      'discounted_price': discountedPrice,
      'discount_amount': discountAmount,
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    int? price,
    int? stock,
    String? image,
    DateTime? createdAt,
    int? quantity,
    double? discount,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      image: image ?? this.image,
      createdAt: createdAt ?? this.createdAt,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
    );
  }
}
