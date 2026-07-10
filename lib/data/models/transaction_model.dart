// models/transaction_model.dart
import 'dart:convert';

class TransactionModel {
  final int? id;
  final int userId;
  final List<Map<String, dynamic>> products;
  final int totalAmount;
  final int paidAmount;
  final int changeAmount;
  final DateTime createdAt;
  final String status;

  TransactionModel({
    this.id,
    required this.userId,
    required this.products,
    required this.totalAmount,
    required this.paidAmount,
    required this.changeAmount,
    required this.createdAt,
    this.status = 'completed',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'products': _productsToJson(),
      'total_amount': totalAmount,
      'paid_amount': paidAmount,
      'change_amount': changeAmount,
      'created_at': createdAt.toIso8601String(),
      'status': status,
    };
  }

  String _productsToJson() {
    try {
      return jsonEncode(products
          .map((product) => {
                'name': product['name']?.toString() ?? '',
                'price': _parseIntSafely(product['price']),
                'quantity': _parseIntSafely(product['quantity']),
                'discount': (product['discount'] ?? 0.0).toDouble(),
              })
          .toList());
    } catch (e) {
      print('Error converting products to JSON: $e');
      return '[]';
    }
  }

  static int _parseIntSafely(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    return 0;
  }

  static TransactionModel fromMap(Map<String, dynamic> map) {
    try {
      return TransactionModel(
        id: _parseIntSafely(map['id']),
        userId: _parseIntSafely(map['user_id']),
        products: _parseProducts(map['products']),
        totalAmount: _parseIntSafely(map['total_amount']),
        paidAmount: _parseIntSafely(map['paid_amount']),
        changeAmount: _parseIntSafely(map['change_amount']),
        createdAt: _parseDateTime(map['created_at']),
        status: map['status']?.toString() ?? 'completed',
      );
    } catch (e) {
      print('Error creating TransactionModel from map: $e');
      return TransactionModel(
        id: _parseIntSafely(map['id']),
        userId: _parseIntSafely(map['user_id']),
        products: [],
        totalAmount: 0,
        paidAmount: 0,
        changeAmount: 0,
        createdAt: DateTime.now(),
        status: 'error',
      );
    }
  }

  static DateTime _parseDateTime(dynamic dateTimeString) {
    try {
      if (dateTimeString == null) return DateTime.now();
      if (dateTimeString is DateTime) return dateTimeString;
      if (dateTimeString is String) {
        if (dateTimeString.isEmpty) return DateTime.now();
        return DateTime.parse(dateTimeString);
      }
      return DateTime.now();
    } catch (e) {
      return DateTime.now();
    }
  }

  static List<Map<String, dynamic>> _parseProducts(dynamic productsData) {
    try {
      if (productsData == null) return [];

      String productsString;
      if (productsData is String) {
        productsString = productsData;
      } else if (productsData is List) {
        productsString = jsonEncode(productsData);
      } else {
        productsString = productsData.toString();
      }

      if (productsString.isEmpty || productsString == '[]') {
        return [];
      }

      final decoded = jsonDecode(productsString);
      if (decoded is! List) return [];

      final List<Map<String, dynamic>> result = [];

      for (final item in decoded) {
        if (item is Map<String, dynamic>) {
          result.add({
            'name': item['name']?.toString() ?? 'Unknown Product',
            'price': _parseIntSafely(item['price']),
            'quantity': _parseIntSafely(item['quantity']),
            'discount': (item['discount'] ?? 0.0).toDouble(),
          });
        } else if (item is Map) {
          result.add({
            'name': item['name']?.toString() ?? 'Unknown Product',
            'price': _parseIntSafely(item['price']),
            'quantity': _parseIntSafely(item['quantity']),
            'discount': (item['discount'] ?? 0.0).toDouble(),
          });
        }
      }

      return result;
    } catch (e) {
      print('Error parsing products: $e');
      return [];
    }
  }

  int get totalItems => products.fold(
      0, (sum, product) => sum + _parseIntSafely(product['quantity']));

  double get totalAmountAsDouble => totalAmount.toDouble();
  double get paidAmountAsDouble => paidAmount.toDouble();
  double get changeAmountAsDouble => changeAmount.toDouble();

  bool get isValid {
    return userId > 0 &&
        totalAmount >= 0 &&
        paidAmount >= 0 &&
        changeAmount >= 0 &&
        products.isNotEmpty;
  }

  TransactionModel copyWith({
    int? id,
    int? userId,
    List<Map<String, dynamic>>? products,
    int? totalAmount,
    int? paidAmount,
    int? changeAmount,
    DateTime? createdAt,
    String? status,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      products: products ?? this.products,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      changeAmount: changeAmount ?? this.changeAmount,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }

  @override
  String toString() {
    return 'TransactionModel(id: $id, userId: $userId, products: $products, totalAmount: $totalAmount, paidAmount: $paidAmount, changeAmount: $changeAmount, createdAt: $createdAt, status: $status)';
  }
}