import 'package:sqflite/sqflite.dart';
import 'package:stall_inventory/data/models/product_tag.dart';
import 'package:stall_inventory/data/repositories/repository_base.dart';

class ProductTagRepository extends RepositoryBase<ProductTag> {
  ProductTagRepository(super.databaseProvider);

  @override
  Future<void> insert(ProductTag productTag) async {
    final db = await databaseProvider.database;
    await db.insert(
      'ProductTag',
      productTag.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> insertAll(List<ProductTag> productTags) async {
    final db = await databaseProvider.database;
    final batch = db.batch();
    for (final productTag in productTags) {
      batch.insert(
        'ProductTag',
        productTag.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit();
  }

  @override
  Future<List<ProductTag>> getAll() async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> productTagMaps = await db.query(
      'ProductTag',
    );

    return productTagMaps
        .map(
          (map) => ProductTag(
            product: map['product'] as int,
            tag: map['tag'] as int,
          ),
        )
        .toList();
  }

  @override
  Future<List<ProductTag>> getFilteredItems(String filterQuery) {
    throw UnimplementedError();
  }

  @override
  Future<void> update(ProductTag productTag) async {
    final db = await databaseProvider.database;
    await db.update(
      'ProductTag',
      productTag.toMap(),
      where: 'product = ? AND tag = ?',
      whereArgs: [productTag.product, productTag.tag],
    );
  }

  @override
  Future<void> delete(ProductTag productTag) async {
    final db = await databaseProvider.database;
    await db.delete(
      'ProductTag',
      where: 'product = ? AND tag = ?',
      whereArgs: [productTag.product, productTag.tag],
    );
  }

  Future<void> deleteByProductId(int productId) async {
    final db = await databaseProvider.database;
    await db.delete('ProductTag', where: 'product = ?', whereArgs: [productId]);
  }

  Future<void> deleteByTagId(int tagId) async {
    final db = await databaseProvider.database;
    await db.delete('ProductTag', where: 'tag = ?', whereArgs: [tagId]);
  }
}
