import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/food_item.dart';
import '../models/customer_tab.dart';
import '../models/tab_item.dart';

class DatabaseService {
  static Database? _database;
  static const String dbName = 'sambag_inventory.db';

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), dbName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  static Future<void> _createDatabase(Database db, int version) async {
    // Items table
    await db.execute('''
      CREATE TABLE food_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        quantity TEXT NOT NULL,
        category TEXT NOT NULL,
        date_purchased INTEGER,
        expiration_date INTEGER,
        notes TEXT,
        image_path TEXT,
        price REAL,
        stock INTEGER NOT NULL
      )
    ''');

    // Customer tabs table
    await db.execute('''
      CREATE TABLE customer_tabs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customer_name TEXT NOT NULL,
        created_date INTEGER NOT NULL,
        settled_date INTEGER,
        is_settled INTEGER NOT NULL DEFAULT 0,
        total_amount REAL NOT NULL DEFAULT 0.0
      )
    ''');

    // Tab items table
    await db.execute('''
      CREATE TABLE tab_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tab_id INTEGER NOT NULL,
        product_name TEXT NOT NULL,
        price REAL NOT NULL,
        quantity INTEGER NOT NULL,
        total_price REAL NOT NULL,
        added_date INTEGER NOT NULL,
        FOREIGN KEY (tab_id) REFERENCES customer_tabs (id) ON DELETE CASCADE
      )
    ''');
  }

  // Items CRUD operations
  static Future<int> insertFoodItem(FoodItem item) async {
    final db = await database;
    return await db.insert('food_items', item.toMap());
  }

  static Future<List<FoodItem>> getAllFoodItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'food_items',
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return List.generate(maps.length, (i) => FoodItem.fromMap(maps[i]));
  }

  static Future<FoodItem?> getFoodItemById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'food_items',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return FoodItem.fromMap(maps.first);
    }
    return null;
  }

  static Future<int> updateFoodItem(FoodItem item) async {
    final db = await database;
    return await db.update(
      'food_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  static Future<int> deleteFoodItem(int id) async {
    final db = await database;
    return await db.delete(
      'food_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<FoodItem>> searchFoodItems(String query) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'food_items',
      where: 'name LIKE ? OR category LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return List.generate(maps.length, (i) => FoodItem.fromMap(maps[i]));
  }

  // Customer Tabs CRUD operations
  static Future<int> insertCustomerTab(CustomerTab tab) async {
    final db = await database;
    return await db.insert('customer_tabs', tab.toMap());
  }

  static Future<List<CustomerTab>> getAllCustomerTabs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'customer_tabs',
      orderBy: 'customer_name COLLATE NOCASE ASC',
    );
    return List.generate(maps.length, (i) => CustomerTab.fromMap(maps[i]));
  }

  static Future<List<CustomerTab>> getOpenTabs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'customer_tabs',
      where: 'is_settled = ?',
      whereArgs: [0],
      orderBy: 'customer_name COLLATE NOCASE ASC',
    );
    return List.generate(maps.length, (i) => CustomerTab.fromMap(maps[i]));
  }

  static Future<List<CustomerTab>> getSettledTabs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'customer_tabs',
      where: 'is_settled = ?',
      whereArgs: [1],
      orderBy: 'customer_name COLLATE NOCASE ASC',
    );
    return List.generate(maps.length, (i) => CustomerTab.fromMap(maps[i]));
  }

  static Future<int> updateCustomerTab(CustomerTab tab) async {
    final db = await database;
    return await db.update(
      'customer_tabs',
      tab.toMap(),
      where: 'id = ?',
      whereArgs: [tab.id],
    );
  }

  static Future<int> settleTab(int tabId) async {
    final db = await database;
    return await db.update(
      'customer_tabs',
      {
        'is_settled': 1,
        'settled_date': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'id = ?',
      whereArgs: [tabId],
    );
  }

  static Future<int> restoreTab(int tabId) async {
    final db = await database;
    return await db.update(
      'customer_tabs',
      {
        'is_settled': 0,
        'settled_date': null,
      },
      where: 'id = ?',
      whereArgs: [tabId],
    );
  }

  static Future<int> deleteCustomerTab(int id) async {
    final db = await database;
    return await db.delete(
      'customer_tabs',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Tab Items CRUD operations
  static Future<int> insertTabItem(TabItem item) async {
    final db = await database;
    final itemId = await db.insert('tab_items', item.toMap());

    // Update tab total amount
    await _updateTabTotal(item.tabId);

    return itemId;
  }

  static Future<List<TabItem>> getTabItems(int tabId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'tab_items',
      where: 'tab_id = ?',
      whereArgs: [tabId],
      orderBy: 'added_date ASC',
    );
    return List.generate(maps.length, (i) => TabItem.fromMap(maps[i]));
  }

  static Future<int> updateTabItem(TabItem item) async {
    final db = await database;
    final result = await db.update(
      'tab_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );

    // Update tab total amount
    await _updateTabTotal(item.tabId);

    return result;
  }

  static Future<int> deleteTabItem(int id, int tabId) async {
    final db = await database;
    final result = await db.delete(
      'tab_items',
      where: 'id = ?',
      whereArgs: [id],
    );

    // Update tab total amount
    await _updateTabTotal(tabId);

    return result;
  }

  static Future<void> _updateTabTotal(int tabId) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.rawQuery(
      'SELECT SUM(total_price) as total FROM tab_items WHERE tab_id = ?',
      [tabId],
    );

    final double total = result.first['total']?.toDouble() ?? 0.0;

    await db.update(
      'customer_tabs',
      {'total_amount': total},
      where: 'id = ?',
      whereArgs: [tabId],
    );
  }

  static Future<List<String>> getCategories() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery(
      'SELECT DISTINCT category FROM food_items ORDER BY category',
    );
    return maps.map((map) => map['category'] as String).toList();
  }
}
