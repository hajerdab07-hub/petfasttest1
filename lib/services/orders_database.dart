import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class OrdersDatabase {
  OrdersDatabase._();
  static final OrdersDatabase instance = OrdersDatabase._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getDatabasesPath();
    final path = join(dir, 'petfast.db');

    _db = await openDatabase(
      path,
      version: 3,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await _createOrders(db);
        await _createProducts(db);
        await _addActiveColumn(db);
        await _createOrderItems(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createProducts(db);
          await _createOrderItems(db);
        }
        if (oldVersion < 3) {
          await _addActiveColumn(db);
        }
      },
    );
    return _db!;
  }

  _createOrders(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customer_name TEXT,
        phone TEXT,
        address TEXT,
        total TEXT,
        total_value REAL,
        items_summary TEXT
      )
    ''');
  }

  _createProducts(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS products (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        category TEXT NOT NULL,
        image_path TEXT NOT NULL,
        discount_percent REAL NOT NULL DEFAULT 0.0
      )
    ''');
  }

  _addActiveColumn(Database db) async {
    await db.execute(
        'ALTER TABLE products ADD COLUMN is_active INTEGER NOT NULL DEFAULT 1');
  }

  _createOrderItems(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS order_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER NOT NULL,
        product_id TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unit_price REAL NOT NULL,
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
      )
    ''');
  }

  insertOrder({
    required String customerName,
    required String phone,
    required String address,
    required String totalFormatted,
    required double totalValue,
    required String itemsSummary,
  }) async {
    final db = await database;
    return db.insert('orders', {
      'customer_name': customerName,
      'phone': phone,
      'address': address,
      'total': totalFormatted,
      'total_value': totalValue,
      'items_summary': itemsSummary,
    });
  }

  fetchOrders() async {
    final db = await database;
    return db.query('orders', orderBy: 'id DESC');
  }

  upsertProduct({
    required String id,
    required String name,
    required double price,
    required String category,
    required String imagePath,
    double discountPercent = 0.0,
  }) async {
    final db = await database;
    final values = {
      'name': name,
      'price': price,
      'category': category,
      'image_path': imagePath,
      'discount_percent': discountPercent,
    };
    // تحديث أولاً، لأن replace يحذف الصف ويكسر FOREIGN KEY
    final count = await db
        .update('products', values, where: 'id = ?', whereArgs: [id]);
    if (count == 0) {
      await db.insert('products', {'id': id, ...values});
    }
  }

  // لعناصر السلة غير الموجودة في المتجر (تُحفظ مخفية)
  insertHiddenProductIfMissing({
    required String id,
    required String name,
    required double price,
    required String category,
    required String imagePath,
  }) async {
    final db = await database;
    await db.insert(
      'products',
      {
        'id': id,
        'name': name,
        'price': price,
        'category': category,
        'image_path': imagePath,
        'is_active': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // يضيف المنتج الافتراضي فقط لو مش موجود
  seedProduct(Map<String, Object?> values) async {
    final db = await database;
    await db.insert('products', values,
        conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  fetchProducts() async {
    final db = await database;
    return db.query('products', where: 'is_active = 1', orderBy: 'id ASC');
  }

  deleteProductRow(String id) async {
    final db = await database;
    await db.update('products', {'is_active': 0},
        where: 'id = ?', whereArgs: [id]);
  }

  insertOrderItem({
    required int orderId,
    required String productId,
    required int quantity,
    required double unitPrice,
  }) async {
    final db = await database;
    await db.insert('order_items', {
      'order_id': orderId,
      'product_id': productId,
      'quantity': quantity,
      'unit_price': unitPrice,
    });
  }
}