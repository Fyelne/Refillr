import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  static final DatabaseProvider instance = DatabaseProvider._init();
  static Database? _database;

  DatabaseProvider._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'stall_database.db');
    return await openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute(_createProductTableQuery);
    await db.execute(_createTagTableQuery);
    await db.execute(_createProductTagTableQuery);
    await db.execute(_createSuperTagTableQuery);
    await db.execute(_createRefillLogTableQuery);
  }

  // SQL Creation Queries
  static const String _createProductTableQuery = '''
    CREATE TABLE Product(
      id INTEGER PRIMARY KEY,
      code TEXT NOT NULL,
      name TEXT NOT NULL,
      simpleName TEXT,
      stock INTEGER
    )
  ''';

  static const String _createTagTableQuery = '''
    CREATE TABLE Tag(
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL,
      color INTEGER
    )
  ''';

  static const String _createProductTagTableQuery = '''
    CREATE TABLE ProductTag(
      product INTEGER NOT NULL,
      tag INTEGER NOT NULL,
      FOREIGN KEY(product) REFERENCES Product(id),
      FOREIGN KEY(tag) REFERENCES Tag(id),
      PRIMARY KEY(product, tag)
    )
  ''';

  static const String _createSuperTagTableQuery = '''
    CREATE TABLE SuperTag (
      parent INTEGER NOT NULL,
      child INTEGER NOT NULL,
      FOREIGN KEY(parent) REFERENCES Tag(id),
      FOREIGN KEY(child) REFERENCES Tag(id),
      PRIMARY KEY(parent, child)
    );
  ''';

  static const String _createRefillLogTableQuery = '''
    CREATE TABLE RefillLog (
      id INTEGER PRIMARY KEY,
      date TEXT NOT NULL,
      amount INTEGER NOT NULL,
      productId INTEGER NOT NULL,
      FOREIGN KEY(productId) REFERENCES Product(id)
    );
  ''';
}
