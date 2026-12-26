import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Helper {
  static Database? _database;

  Future<Database> db() async {
    if (_database != null) {
      return _database!;
    }

    String databasePath = await getDatabasesPath();
    String pathDB = join(databasePath, 'data.db');

    _database = await openDatabase(
      pathDB,
      version: 1,
      onCreate: (database, version) async {
        await createTable(database);
      },
    );

    return _database!;
  }

  Future<void> createTable(Database database) async {
    await database.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL
      )
    ''');
  }

  Future<int> addItem(String title, String description) async {
    final database = await db();

    return await database.insert(
      'items',
      {
        'title': title,
        'description': description,
      },
    );
  }

  Future<List<Map<String, dynamic>>> readItem() async {
    final database = await db();

    return await database.query(
      'items',
      orderBy: 'id DESC',
    );
  }

  Future<int> updateItem(
    int id,
    String title,
    String description,
  ) async {
    final database = await db();

    return await database.update(
      'items',
      {
        'title': title,
        'description': description,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteItem(int id) async {
    final database = await db();

    return await database.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
