import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;
  static const String DB_NAME = 'feedback.db';
  static const String TABLE = 'feedbacks';

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), DB_NAME);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $TABLE(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT,
            email TEXT,
            message TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertFeedback(Map<String, dynamic> row) async {
    var database = await db;
    return await database.insert(TABLE, row);
  }

  Future<List<Map<String, dynamic>>> getAllFeedbacks() async {
    var database = await db;
    return await database.query(TABLE);
  }
}
