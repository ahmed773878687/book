import 'package:book_shelf/app/data/local/db/database_service.dart';

class AuthRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) return maps.first;
    return null;
  }

  Future<int> register({required String name, required String email, required String password, required String role}) async {
    final db = await _dbService.database;
    return await db.insert('users', {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    });
  }

  Future<bool> isEmailTaken(String email) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return maps.isNotEmpty;
  }
}
