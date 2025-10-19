import 'package:stall_inventory/data/providers/database_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter_settings_screens/flutter_settings_screens.dart';

class StatsRepository {
  final DatabaseProvider databaseProvider;
  Future<Database> get _db async => await databaseProvider.database;
  StatsRepository(this.databaseProvider);

  /// Total number of products
  Future<int> getTotalProducts() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT COUNT(*) as total FROM Product');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Products that have low stock (e.g., <= threshold)
  Future<int> getLowStockCount({int threshold = -1}) async {
    if (threshold < 0) {
      double thresholdPreference = Settings.getValue("key-low-stock") ?? 5.0;
      threshold = thresholdPreference.toInt();
    }
    final db = await _db;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as lowCount FROM Product WHERE stock <= ?',
      [threshold],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Number of refills done this month
  Future<int> getRefillsThisMonth() async {
    final db = await _db;
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1).toIso8601String();
    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as refillCount 
      FROM RefillLog 
      WHERE date >= ?
    ''',
      [startOfMonth],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getQuantityRefilled() async {
    final db = await _db;
    final result = await db.rawQuery('''
      SELECT SUM(amount) as totalRefilled
      FROM RefillLog
      WHERE amount > 0
    ''');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Stock level per product (for bar graph)
  Future<List<Map<String, dynamic>>> getStockLevels({int limit = 10}) async {
    final db = await _db;
    return db.rawQuery(
      'SELECT name, stock FROM Product ORDER BY stock DESC LIMIT ?',
      [limit],
    );
  }

  /// Most refilled products
  Future<List<Map<String, dynamic>>> getMostRefilledProducts({
    int limit = 10,
  }) async {
    final db = await _db;
    return db.rawQuery(
      '''
      SELECT P.name, SUM(R.amount) as totalRefilled
      FROM RefillLog R
      JOIN Product P ON P.id = R.productId
      GROUP BY P.id
      ORDER BY totalRefilled DESC
      LIMIT ?
    ''',
      [limit],
    );
  }

  /// Refill frequency over time (for line chart)
  Future<List<Map<String, dynamic>>> getRefillFrequency() async {
    final db = await _db;
    return db.rawQuery('''
      SELECT strftime('%Y-%m-%d', date) as day, COUNT(*) as refillCount
      FROM RefillLog
      GROUP BY day
      ORDER BY day ASC
    ''');
  }

  /// Tag hierarchy (for sunburst chart)
  Future<List<Map<String, dynamic>>> getTagHierarchy() async {
    final db = await _db;
    return db.rawQuery('''
      SELECT 
        parentTag.name as parentName,
        childTag.name as childName
      FROM SuperTag S
      JOIN Tag parentTag ON parentTag.id = S.parent
      JOIN Tag childTag ON childTag.id = S.child
    ''');
  }

  /// Detailed product list with stock
  Future<List<Map<String, dynamic>>> getDetailedProductList() async {
    final db = await _db;
    return db.rawQuery('''
      SELECT 
        P.id, P.name, P.stock,
        GROUP_CONCAT(T.name, ', ') as tags
      FROM Product P
      LEFT JOIN ProductTag PT ON PT.product = P.id
      LEFT JOIN Tag T ON T.id = PT.tag
      GROUP BY P.id
      ORDER BY P.stock ASC
    ''');
  }

  /// Summary of refills (total amount, total count, last refill date)
  Future<Map<String, dynamic>> getRefillLogSummary() async {
    final db = await _db;
    final result = await db.rawQuery('''
      SELECT 
        COUNT(*) as refillCount,
        SUM(amount) as totalAmount,
        MAX(date) as lastRefill
      FROM RefillLog
    ''');
    return result.first;
  }

  /// Stock Heatmap (returns all products with stock, you can visualize by tags or categories)
  Future<List<Map<String, dynamic>>> getStockHeatmapData() async {
    final db = await _db;
    return db.rawQuery('''
      SELECT 
        P.id, P.name, P.stock, 
        GROUP_CONCAT(T.name, ', ') as tags
      FROM Product P
      LEFT JOIN ProductTag PT ON PT.product = P.id
      LEFT JOIN Tag T ON T.id = PT.tag
      GROUP BY P.id
    ''');
  }

  /// Refill trend sparkline (daily or weekly refill totals)
  Future<List<Map<String, dynamic>>> getRefillTrend({
    bool weekly = false,
  }) async {
    final db = await _db;
    final groupFormat = weekly ? '%Y-%W' : '%Y-%m-%d';
    return db.rawQuery('''
      SELECT 
        strftime('$groupFormat', date) as period,
        SUM(amount) as totalRefilled
      FROM RefillLog
      GROUP BY period
      ORDER BY period ASC
    ''');
  }

  /// Tag relationship network (for graph visualization)
  Future<List<Map<String, dynamic>>> getTagNetworkRelations() async {
    final db = await _db;
    return db.rawQuery('''
      SELECT 
        parentTag.name as source,
        childTag.name as target
      FROM SuperTag S
      JOIN Tag parentTag ON parentTag.id = S.parent
      JOIN Tag childTag ON childTag.id = S.child
    ''');
  }

  /// Low stock products list
  Future<List<Map<String, dynamic>>> getLowStockProducts({
    int threshold = -1,
  }) async {
    if (threshold < 0) {
      double thresholdPreference = Settings.getValue("key-low-stock") ?? 5.0;
      threshold = thresholdPreference.toInt();
    }

    final db = await _db;
    return db.rawQuery(
      '''
    SELECT 
      P.id, P.name, P.stock,
      GROUP_CONCAT(T.name, ', ') as tags
    FROM Product P
    LEFT JOIN ProductTag PT ON PT.product = P.id
    LEFT JOIN Tag T ON T.id = PT.tag
    WHERE P.stock <= ?
    GROUP BY P.id
    ORDER BY P.stock ASC
  ''',
      [threshold],
    );
  }
}
