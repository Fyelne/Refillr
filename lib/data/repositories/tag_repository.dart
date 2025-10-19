import 'dart:ui';

import 'package:sqflite/sqflite.dart';
import 'package:stall_inventory/data/models/product.dart';
import 'package:stall_inventory/data/models/super_tag.dart';
import 'package:stall_inventory/data/models/tag.dart';
import 'package:stall_inventory/data/repositories/product_tag_repository.dart';
import 'package:stall_inventory/data/repositories/repository_base.dart';
import 'package:stall_inventory/data/repositories/super_tag_repository.dart';

class TagRepository extends RepositoryBase<Tag> {
  TagRepository(super.databaseProvider);

  @override
  Future<List<Tag>> getFilteredItems(String filterQuery) async {
    final db = await databaseProvider.database;

    List<Map<String, Object?>> tagMaps = await db.query(
      'Tag',
      where: 'name LIKE ?',
      whereArgs: ['%$filterQuery%'],
      orderBy: 'name',
    );

    final List<Map<String, Object?>> superTagMaps = await db.query(
      'Tag',
      where:
          'id IN (SELECT child FROM SuperTag WHERE parent IN (SELECT id FROM Tag WHERE name LIKE ?))',
      whereArgs: ['%$filterQuery%'],
      orderBy: 'name',
    );

    return (tagMaps + superTagMaps)
        .map(
          (map) => Tag(
            id: map['id'] as int,
            name: map['name'] as String,
            color: map['color'] != null ? Color(map['color'] as int) : null,
          ),
        )
        .toList()
        .toSet()
        .toList();
  }

  @override
  Future<void> insert(Tag tag, {superTagIds}) async {
    final db = await databaseProvider.database;
    final int newId = (await db.insert(
      'Tag',
      tag.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    ));

    if (superTagIds != null) {
      List<SuperTag> superTags = [];

      for (int tagId in superTagIds) {
        superTags.add(SuperTag(parentTagId: newId, childTagId: tagId));
      }

      await SuperTagRepository(databaseProvider).insertAll(superTags);
    }
  }

  @override
  Future<List<Tag>> getAll() async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> tagMaps = await db.query('Tag');

    return tagMaps
        .map(
          (map) => Tag(
            id: map['id'] as int,
            name: map['name'] as String,
            color: map['color'] != null ? Color(map['color'] as int) : null,
          ),
        )
        .toList();
  }

  Future<List<Product>> getProductsByTagId(
    int tagId, {
    String sortBy = 'name',
    bool isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> productMaps = await db.query(
      'Product',
      where: 'id IN (SELECT product FROM ProductTag WHERE tag = ?)',
      whereArgs: [tagId],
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

  Future<List<Tag>> getTagsByProductId(
    int productId, {
    String sortBy = 'name',
    bool isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> tagMaps = await db.query(
      'Tag',
      where: 'id IN (SELECT tag FROM ProductTag WHERE product = ?)',
      whereArgs: [productId],
      orderBy: '$sortBy ${isAscending ? 'ASC' : 'DESC'}',
    );

    return tagMaps
        .map(
          (map) => Tag(
            id: map['id'] as int,
            name: map['name'] as String,
            color: map['color'] != null ? Color(map['color'] as int) : null,
          ),
        )
        .toList();
  }

  Future<List<Tag>> getSuperTagsByChildId(
    int tagId, {
    String sortBy = 'name',
    bool isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> tagMaps = await db.query(
      'Tag',
      where: 'id IN (SELECT parent FROM SuperTag WHERE child = ?)',
      whereArgs: [tagId],
      orderBy: '$sortBy ${isAscending ? 'ASC' : 'DESC'}',
    );

    return tagMaps
        .map(
          (map) => Tag(
            id: map['id'] as int,
            name: map['name'] as String,
            color: map['color'] != null ? Color(map['color'] as int) : null,
          ),
        )
        .toList();
  }

  Future<List<Tag>> getSuperTagsByParentId(
    int tagId, {
    String sortBy = 'name',
    bool isAscending = true,
  }) async {
    final db = await databaseProvider.database;
    final List<Map<String, Object?>> tagMaps = await db.query(
      'Tag',
      where: 'id IN (SELECT child FROM SuperTag WHERE parent = ?)',
      whereArgs: [tagId],
      orderBy: '$sortBy ${isAscending ? 'ASC' : 'DESC'}',
    );

    return tagMaps
        .map(
          (map) => Tag(
            id: map['id'] as int,
            name: map['name'] as String,
            color: map['color'] != null ? Color(map['color'] as int) : null,
          ),
        )
        .toList();
  }

  @override
  Future<void> update(Tag tag, {superTagIds}) async {
    final db = await databaseProvider.database;

    await db.update('Tag', tag.toMap(), where: 'id = ?', whereArgs: [tag.id]);

    if (superTagIds != null) {
      List<SuperTag> superTags = [];

      for (int tagId in superTagIds) {
        superTags.add(SuperTag(parentTagId: tagId, childTagId: tag.id));
      }

      await SuperTagRepository(databaseProvider).insertAll(superTags);
    }
  }

  @override
  Future<void> delete(Tag item) async {
    final db = await databaseProvider.database;
    ProductTagRepository(databaseProvider).deleteByTagId(item.id);
    await db.delete('Tag', where: 'id = ?', whereArgs: [item.id]);
  }
}
