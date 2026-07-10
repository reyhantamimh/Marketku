import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../../data/models/transaction_model.dart';
import '../../data/models/product_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'marketku.db');
    return await openDatabase(
      path,
      version: 9, // Increment version for removing description column
      onCreate: _createDatabase,
      onUpgrade: _upgradeDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        name TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Products table without description column
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price INTEGER NOT NULL,
        stock INTEGER NOT NULL DEFAULT 0,
        image TEXT,
        created_at TEXT NOT NULL,
        discount REAL NOT NULL DEFAULT 0.0
      )
    ''');

    // Transactions table
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        products TEXT NOT NULL DEFAULT '[]',
        total_amount INTEGER NOT NULL DEFAULT 0,
        paid_amount INTEGER NOT NULL DEFAULT 0,
        change_amount INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL, 
        status TEXT NOT NULL DEFAULT 'completed',
        FOREIGN KEY (user_id) REFERENCES users (id)
      )
    ''');

    // Transaction Details table
    await db.execute('''
      CREATE TABLE transaction_details (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaction_id INTEGER NOT NULL,
        product_name TEXT NOT NULL,
        product_price INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        subtotal INTEGER NOT NULL,
        discount_percent REAL NOT NULL DEFAULT 0.0,
        discount_amount INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (transaction_id) REFERENCES transactions (id) ON DELETE CASCADE
      )
    ''');

    await _insertDefaults(db);
  }

  Future<void> _upgradeDatabase(
      Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 7) {
      // Add discount columns
      try {
        await db.execute(
            'ALTER TABLE products ADD COLUMN discount REAL NOT NULL DEFAULT 0.0');
        await db.execute(
            'ALTER TABLE transaction_details ADD COLUMN discount_percent REAL NOT NULL DEFAULT 0.0');
        await db.execute(
            'ALTER TABLE transaction_details ADD COLUMN discount_amount INTEGER NOT NULL DEFAULT 0');
      } catch (e) {
        // Columns might already exist
      }
    }

    if (oldVersion < 8) {
      // Add description column
      try {
        await db.execute('ALTER TABLE products ADD COLUMN description TEXT');
      } catch (e) {
        // Column might already exist
      }
    }

    if (oldVersion < 9) {
      // Remove description column by recreating table
      try {
        // Create new table without description
        await db.execute('''
          CREATE TABLE products_new (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            price INTEGER NOT NULL,
            stock INTEGER NOT NULL DEFAULT 0,
            image TEXT,
            created_at TEXT NOT NULL,
            discount REAL NOT NULL DEFAULT 0.0
          )
        ''');

        // Copy data without description column
        await db.execute('''
          INSERT INTO products_new (id, name, price, stock, image, created_at, discount)
          SELECT id, name, price, stock, image, created_at, discount FROM products
        ''');

        // Drop old table
        await db.execute('DROP TABLE products');

        // Rename new table
        await db.execute('ALTER TABLE products_new RENAME TO products');
      } catch (e) {
        // Handle error if needed
      }
    }

    await _insertDefaults(db);
  }

  Future<void> _insertDefaults(Database db) async {
    // Insert default admin user
    try {
      final exists =
          await db.query('users', where: 'username = ?', whereArgs: ['admin']);
      if (exists.isEmpty) {
        await db.insert('users', {
          'username': 'admin',
          'password': _hashPassword('admin123'),
          'name': 'Administrator',
          'created_at': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {}

    // Insert default products without descriptions
    try {
      final products = await db.query('products');
      if (products.isEmpty) {
        final defaultProducts = [
          {
            'name': 'Susu Coklat',
            'price': 4000,
            'stock': 20,
            'image': 'assets/images/GAMBAR1.jpeg',
            'discount': 0.0
          },
          {
            'name': 'Roti Tawar',
            'price': 15000,
            'stock': 20,
            'image': 'assets/images/GAMBAR2.jpeg',
            'discount': 10.0
          },
          {
            'name': 'Air Mineral',
            'price': 5000,
            'stock': 10,
            'image': 'assets/images/GAMBAR3.jpeg',
            'discount': 0.0
          },
          {
            'name': 'Kopi Hitam',
            'price': 5000,
            'stock': 10,
            'image': 'assets/images/GAMBAR4.jpeg',
            'discount': 5.0
          },
          {
            'name': 'Kripik kentang',
            'price': 6000,
            'stock': 19,
            'image': 'assets/images/GAMBAR5.jpeg',
            'discount': 0.0
          },
          {
            'name': 'Saos Sambal',
            'price': 9000,
            'stock': 19,
            'image': 'assets/images/GAMBAR6.jpeg',
            'discount': 15.0
          },
        ];

        for (var product in defaultProducts) {
          product['created_at'] = DateTime.now().toIso8601String();
          await db.insert('products', product);
        }
      }
    } catch (e) {}
  }

  String _hashPassword(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  // USER OPERATIONS
  Future<Map<String, dynamic>?> loginUser(
      String username, String password) async {
    final db = await database;
    final result = await db.query('users',
        where: 'username = ? AND password = ?',
        whereArgs: [username, _hashPassword(password)]);
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> registerUser(
      String username, String password, String name) async {
    final db = await database;
    return await db.insert('users', {
      'username': username,
      'password': _hashPassword(password),
      'name': name,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<bool> isUsernameExists(String username) async {
    final db = await database;
    final result =
        await db.query('users', where: 'username = ?', whereArgs: [username]);
    return result.isNotEmpty;
  }

  // PRODUCT OPERATIONS
  Future<int> insertProduct(ProductModel product) async {
    final db = await database;
    final productMap = product.toMap()..remove('id');
    return await db.insert('products', productMap);
  }

  Future<List<ProductModel>> getAllProducts() async {
    final db = await database;
    final maps = await db.query('products', orderBy: 'created_at DESC');
    return maps.map((map) => ProductModel.fromMap(map)).toList();
  }

  Future<ProductModel?> getProductById(int id) async {
    final db = await database;
    final maps = await db.query('products', where: 'id = ?', whereArgs: [id]);
    return maps.isNotEmpty ? ProductModel.fromMap(maps.first) : null;
  }

  Future<int> updateProduct(ProductModel product) async {
    final db = await database;
    return await db.update('products', product.toMap(),
        where: 'id = ?', whereArgs: [product.id]);
  }

  Future<int> updateProductStock(int productId, int newStock) async {
    final db = await database;
    return await db.update('products', {'stock': newStock},
        where: 'id = ?', whereArgs: [productId]);
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final db = await database;
    final maps = await db.query('products',
        where: 'name LIKE ?', whereArgs: ['%$query%'], orderBy: 'name ASC');
    return maps.map((map) => ProductModel.fromMap(map)).toList();
  }

  // TRANSACTION OPERATIONS
  Future<int> saveCompleteTransaction({
    required int userId,
    required List<Map<String, dynamic>> purchasedProducts,
    required int totalAmount,
    required int totalItems,
    required int paymentAmount,
    required int changeAmount,
  }) async {
    final db = await database;
    final transaction = TransactionModel(
      userId: userId,
      products: purchasedProducts,
      totalAmount: totalAmount,
      paidAmount: paymentAmount,
      changeAmount: changeAmount,
      createdAt: DateTime.now(),
      status: 'completed',
    );

    return await db.transaction((txn) async {
      final transactionData = transaction.toMap()..remove('id');
      final transactionId = await txn.insert('transactions', transactionData);

      // Update product stock and insert transaction details
      for (var product in purchasedProducts) {
        if (product['id'] != null) {
          final currentData = await txn
              .query('products', where: 'id = ?', whereArgs: [product['id']]);
          if (currentData.isNotEmpty) {
            final currentStock = currentData.first['stock'] as int;
            final newStock = currentStock - _parseInt(product['quantity']);
            await txn.update('products', {'stock': newStock},
                where: 'id = ?', whereArgs: [product['id']]);
          }
        }

        // Insert transaction details
        final discount = (product['discount'] ?? 0.0).toDouble();
        final originalPrice = _parseInt(product['price']);
        final discountAmount =
            discount > 0 ? (originalPrice * discount / 100).round() : 0;
        final quantity = _parseInt(product['quantity']);

        await txn.insert('transaction_details', {
          'transaction_id': transactionId,
          'product_name': product['name']?.toString() ?? 'Unknown Product',
          'product_price': originalPrice,
          'quantity': quantity,
          'subtotal': (originalPrice - discountAmount) * quantity,
          'discount_percent': discount,
          'discount_amount': discountAmount * quantity,
        });
      }
      return transactionId;
    });
  }

  int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Future<List<TransactionModel>> getUserTransactionsAsModels(int userId) async {
    final db = await database;
    final maps = await db.query('transactions',
        where: 'user_id = ?', whereArgs: [userId], orderBy: 'created_at DESC');

    return maps.map((map) {
      final safeMap = {
        'id': map['id'],
        'user_id': map['user_id'],
        'products': map['products'] ?? '[]',
        'total_amount': map['total_amount'] ?? 0,
        'paid_amount': map['paid_amount'] ?? 0,
        'change_amount': map['change_amount'] ?? 0,
        'created_at': map['created_at'] ?? DateTime.now().toIso8601String(),
        'status': map['status'] ?? 'completed',
      };
      return TransactionModel.fromMap(safeMap);
    }).toList();
  }

  Future<List<Map<String, dynamic>>> getUserTransactions(int userId) async {
    final db = await database;
    return await db.query('transactions',
        where: 'user_id = ?', whereArgs: [userId], orderBy: 'created_at DESC');
  }

  Future<List<Map<String, dynamic>>> getAllTransactions() async {
    final db = await database;
    return await db.query('transactions', orderBy: 'created_at DESC');
  }

  Future<List<Map<String, dynamic>>> getTransactionDetails(
      int transactionId) async {
    final db = await database;
    return await db.query('transaction_details',
        where: 'transaction_id = ?', whereArgs: [transactionId]);
  }

  Future<TransactionModel?> getTransactionById(int transactionId) async {
    final db = await database;
    final maps = await db
        .query('transactions', where: 'id = ?', whereArgs: [transactionId]);

    if (maps.isNotEmpty) {
      final safeMap = {
        'id': maps.first['id'],
        'user_id': maps.first['user_id'],
        'products': maps.first['products'] ?? '[]',
        'total_amount': maps.first['total_amount'] ?? 0,
        'paid_amount': maps.first['paid_amount'] ?? 0,
        'change_amount': maps.first['change_amount'] ?? 0,
        'created_at':
            maps.first['created_at'] ?? DateTime.now().toIso8601String(),
        'status': maps.first['status'] ?? 'completed',
      };
      return TransactionModel.fromMap(safeMap);
    }
    return null;
  }

  Future<void> deleteTransaction(int id) async {
    final db = await database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  // UTILITY METHODS
  Future<bool> isUserAdmin(int userId) async {
    final db = await database;
    final result = await db.query('users',
        where: 'id = ? AND username = ?', whereArgs: [userId, 'admin']);
    return result.isNotEmpty;
  }

  Future<Map<String, dynamic>?> getUserById(int userId) async {
    final db = await database;
    final result =
        await db.query('users', where: 'id = ?', whereArgs: [userId]);
    return result.isNotEmpty ? result.first : null;
  }

  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
