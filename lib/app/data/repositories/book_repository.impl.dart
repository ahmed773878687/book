import 'package:book_shelf/app/data/local/db/database_service.dart';

class BookRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Map<String, dynamic>>> getAllBooks() async {
    final db = await _dbService.database;
    return await db.rawQuery('''
      SELECT books.*, categories.code AS categoryCode
      FROM books
      JOIN categories ON books.category_id = categories.id
    ''');
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    final db = await _dbService.database;
    return await db.query('categories');
  }

  Future<int> addBook({
    required String title,
    required String author,
    required int categoryId,
    required int authorId,
    String? filePath,
  }) async {
    final db = await _dbService.database;
    return await db.insert('books', {
      'title': title,
      'author': author,
      'category_id': categoryId,
      'author_id': authorId,
      'file_path': filePath,
    });
  }

  Future<int> updateBook(Map<String, dynamic> bookData) async {
    final db = await _dbService.database;
    return await db.update(
      'books',
      bookData,
      where: 'id = ?',
      whereArgs: [bookData['id']],
    );
  }

  Future<int> deleteBook(int id) async {
    final db = await _dbService.database;
    return await db.delete(
      'books',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
