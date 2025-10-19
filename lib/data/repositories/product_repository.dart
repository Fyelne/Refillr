import 'package:sqflite/sqflite.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/product_tag.dart';
import 'package:stall_inventory/data/models/refill_log.dart';
import 'package:stall_inventory/data/repositories/product_tag_repository.dart';
import 'package:stall_inventory/data/repositories/refill_log_repository.dart';
import 'package:stall_inventory/data/repositories/repository_base.dart';

class ProductRepository extends RepositoryBase<Product> {
  ProductRepository(super.databaseProvider);

  @override
  Future<void> insert(Product product, {tagIds}) async {
    final db = await databaseProvider.database;

    final int newId = (await db.insert(
      'Product',
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    ));

    product.id = newId;

    if (tagIds != null) {
      List<ProductTag> productTags = [];

      for (int tagId in tagIds) {
        productTags.add(ProductTag(product: newId, tag: tagId));
      }

      await ProductTagRepository(databaseProvider).insertAll(productTags);
    }
  }

  @override
  Future<List<Product>> getAll({
    String sortBy = 'name',
    bool isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> productMaps = await db.query(
      'Product',
      orderBy: '$sortBy ${isAscending ? 'ASC' : 'DESC'}',
    );

    return productMaps
        .map(
          (map) => Product(
            id: map['id'] as int,
            code: map['code'] as String,
            name: map['name'] as String,
            simpleName: map['simpleName'] as String?,
            stock: map['stock'] as int,
          ),
        )
        .toList();
  }

  @override
  Future<List<Product>> getFilteredItems(
    String filterQuery, {
    sortBy = 'name',
    isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> productMaps = await db.query(
      'Product',
      where:
          'lower(name) LIKE ? OR lower(code) LIKE ? OR lower(simpleName) LIKE ?',
      whereArgs: ['%$filterQuery%', '%$filterQuery%', '%$filterQuery%'],
      orderBy: '$sortBy ${isAscending ? 'ASC' : 'DESC'}',
    );

    return productMaps
        .map(
          (map) => Product(
            id: map['id'] as int,
            code: map['code'] as String,
            name: map['name'] as String,
            simpleName: map['simpleName'] as String?,
            stock: map['stock'] as int,
          ),
        )
        .toList();
  }

  @override
  Future<void> update(Product product, {tagIds}) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> existingProductMaps = await db.query(
      'Product',
      where: 'id = ?',
      whereArgs: [product.id],
    );
    final existingProduct = existingProductMaps.isNotEmpty
        ? Product.fromJson(existingProductMaps.first)
        : null;
    final newStock = product.stock;

    if (existingProduct != null && existingProduct.stock != newStock) {
      final refillLog = RefillLog(
        id: -1,
        date: DateTime.now(),
        productId: product.id,
        amount: newStock - existingProduct.stock,
      );
      await RefillLogRepository(databaseProvider).insert(refillLog);
    }

    await db.update(
      'Product',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );

    if (tagIds != null) {
      await ProductTagRepository(
        databaseProvider,
      ).deleteByProductId(product.id);
      List<ProductTag> productTags = [];

      for (int tagId in tagIds) {
        productTags.add(ProductTag(product: product.id, tag: tagId));
      }

      await ProductTagRepository(databaseProvider).insertAll(productTags);
    }
  }

  @override
  Future<void> delete(Product product) async {
    final db = await databaseProvider.database;
    RefillLogRepository(databaseProvider).deleteByProductId(product.id);
    ProductTagRepository(databaseProvider).deleteByProductId(product.id);
    await db.delete('Product', where: 'id = ?', whereArgs: [product.id]);
  }
}
