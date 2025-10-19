import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';
import 'package:stall_inventory/data/providers/database_provider.dart';
import 'package:stall_inventory/data/models/super_tag.dart';
import 'package:stall_inventory/data/models/tag.dart';

class SuperTagRepository {
  final DatabaseProvider databaseProvider;

  SuperTagRepository(this.databaseProvider);

  // Insert a SuperTag relationship
  Future<void> insertSuperTag(SuperTag superTag) async {
    // Validate before insertion
    if (!superTag.validate()) {
      throw ArgumentError(
        'Invalid SuperTag: Parent and child must be different and positive',
      );
    }

    final db = await databaseProvider.database;
    await db.insert(
      'SuperTag',
      superTag.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> insertAll(List<SuperTag> superTags) async {
    final db = await databaseProvider.database;
    final batch = db.batch();
    for (final superTag in superTags) {
      batch.insert(
        'SuperTag',
        superTag.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit();
  }

  // Get all SuperTag relationships
  Future<List<SuperTag>> getAllSuperTags() async {
    final db = await databaseProvider.database;
    final List<Map<String, dynamic>> superTagMaps = await db.query('SuperTag');

    return superTagMaps.map((map) => SuperTag.fromMap(map)).toList();
  }

  // Get child tags for a parent tag
  Future<List<Tag>> getChildTags(int parentTagId) async {
    final db = await databaseProvider.database;
    final List<Map<String, dynamic>> childTagMaps = await db.rawQuery(
      '''
      SELECT t.* FROM Tag t
      JOIN SuperTag st ON t.id = st.child
      WHERE st.parent = ?
    ''',
      [parentTagId],
    );

    return childTagMaps
        .map(
          (map) => Tag(
            id: map['id'],
            name: map['name'],
            color: map['color'] != null ? Color(map['color']) : null,
          ),
        )
        .toList();
  }

  // Get parent tags for a child tag
  Future<List<Tag>> getParentTags(int childTagId) async {
    final db = await databaseProvider.database;
    final List<Map<String, dynamic>> parentTagMaps = await db.rawQuery(
      '''
      SELECT t.* FROM Tag t
      JOIN SuperTag st ON t.id = st.parent
      WHERE st.child = ?
    ''',
      [childTagId],
    );

    return parentTagMaps
        .map(
          (map) => Tag(
            id: map['id'],
            name: map['name'],
            color: map['color'] != null ? Color(map['color']) : null,
          ),
        )
        .toList();
  }

  // Remove a specific SuperTag relationship
  Future<void> removeSuperTag(SuperTag superTag) async {
    final db = await databaseProvider.database;
    await db.delete(
      'SuperTag',
      where: 'parent = ? AND child = ?',
      whereArgs: [superTag.parentTagId, superTag.childTagId],
    );
  }

  // Get full tag hierarchy (both up and down)
  Future<Map<String, dynamic>> getTagHierarchy(int tagId) async {
    return {
      'parents': await getParentTags(tagId),
      'children': await getChildTags(tagId),
    };
  }
}
