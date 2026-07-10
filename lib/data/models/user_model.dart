// models/user_model.dart
class User {
  final int? id;
  final String username;
  final String password;
  final String name;
  final String createdAt;

  User({
    this.id,
    required this.username,
    required this.password,
    required this.name,
    required this.createdAt,
  });

  // Convert User object to Map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'name': name,
      'created_at': createdAt,
    };
  }

  // Create User object from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      name: map['name'],
      createdAt: map['created_at'],
    );
  }
}

// models/transaction_model.dart
class Transaction {
  final int? id;
  final int userId;
  final String transactionDate;
  final int totalAmount;
  final int totalItems;
  final int paymentAmount;
  final int changeAmount;
  final List<TransactionDetail>? details;

  Transaction({
    this.id,
    required this.userId,
    required this.transactionDate,
    required this.totalAmount,
    required this.totalItems,
    required this.paymentAmount,
    required this.changeAmount,
    this.details,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'transaction_date': transactionDate,
      'total_amount': totalAmount,
      'total_items': totalItems,
      'payment_amount': paymentAmount,
      'change_amount': changeAmount,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'],
      userId: map['user_id'],
      transactionDate: map['transaction_date'],
      totalAmount: map['total_amount'],
      totalItems: map['total_items'],
      paymentAmount: map['payment_amount'],
      changeAmount: map['change_amount'],
    );
  }
}

// models/transaction_detail_model.dart
class TransactionDetail {
  final int? id;
  final int transactionId;
  final String productName;
  final int productPrice;
  final int quantity;
  final int subtotal;

  TransactionDetail({
    this.id,
    required this.transactionId,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    required this.subtotal,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaction_id': transactionId,
      'product_name': productName,
      'product_price': productPrice,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }

  factory TransactionDetail.fromMap(Map<String, dynamic> map) {
    return TransactionDetail(
      id: map['id'],
      transactionId: map['transaction_id'],
      productName: map['product_name'],
      productPrice: map['product_price'],
      quantity: map['quantity'],
      subtotal: map['subtotal'],
    );
  }
}