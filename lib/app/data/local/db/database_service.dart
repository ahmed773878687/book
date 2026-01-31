import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDb();
    return _database!;
  }

  Future<String> get fullPath async {
    const name = 'public_library_v1.db';
    final path = await getDatabasesPath();
    return join(path, name);
  }

  Future<Database> _initializeDb() async {
    final path = await fullPath;
    var database = await openDatabase(
      path,
      version: 1,
      onCreate: _createDb,
      singleInstance: true,
    );
    return database;
  }

  Future<void> _createDb(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL DEFAULT 'reader'
      )
    ''');

    await db.execute('''
      CREATE TABLE categories(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name_en TEXT NOT NULL,
        name_ar TEXT NOT NULL,
        code TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE books(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        author TEXT NOT NULL,
        category_id INTEGER NOT NULL,
        author_id INTEGER NOT NULL,
        file_path TEXT,
        FOREIGN KEY (category_id) REFERENCES categories (id),
        FOREIGN KEY (author_id) REFERENCES users (id)
      )
    ''');

    // Insert default categories
    await db.insert('categories', {'name_en': 'Fiction', 'name_ar': 'روايات', 'code': 'fiction'});
    await db.insert('categories', {'name_en': 'Science', 'name_ar': 'علوم', 'code': 'science'});
    await db.insert('categories', {'name_en': 'History', 'name_ar': 'تاريخ', 'code': 'history'});

    // Insert admin user
    await db.insert('users', {
      'name': 'Admin',
      'email': 'admin@library.com',
      'password': 'admin',
      'role': 'writer'
    });
  }
}
