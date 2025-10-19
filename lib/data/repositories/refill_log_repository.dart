import 'package:sqflite/sqflite.dart';
import 'package:stall_inventory/data/models/refill_log.dart';
import 'package:stall_inventory/data/repositories/repository_base.dart';

class RefillLogRepository extends RepositoryBase<RefillLog> {
  RefillLogRepository(super.databaseProvider);

  @override
  Future<List<RefillLog>> getAll() async {
    final db = await databaseProvider.database;
    final List<Map<String, dynamic>> maps = await db.query('RefillLog');
    return List.generate(maps.length, (i) {
      return RefillLog(
        id: maps[i]['id'],
        date: maps[i]['date'],
        amount: maps[i]['amount'],
        productId: maps[i]['productId'],
      );
    });
  }

  @override
  Future<List<RefillLog>> getFilteredItems(String filterQuery) async {
    final db = await databaseProvider.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'RefillLog',
      where: 'date = ?',
      whereArgs: ['%$filterQuery%'],
    );
    return List.generate(maps.length, (i) {
      return RefillLog(
        id: maps[i]['id'],
        date: maps[i]['date'],
        amount: maps[i]['amount'],
        productId: maps[i]['productId'],
      );
    });
  }

  @override
  Future<void> insert(RefillLog refillLog) async {
    final db = await databaseProvider.database;
    await db.insert(
      'RefillLog',
      refillLog.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> update(RefillLog refillLog) async {
    final db = await databaseProvider.database;
    await db.update(
      'RefillLog',
      refillLog.toMap(),
      where: 'id = ?',
      whereArgs: [refillLog.id],
    );
  }

  @override
  Future<void> delete(RefillLog item) async {
    final db = await databaseProvider.database;
    await db.delete('RefillLog', where: 'id = ?', whereArgs: [item.id]);
  }

  Future<void> deleteByProductId(int productId) async {
    final db = await databaseProvider.database;
    await db.delete(
      'RefillLog',
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }
}
