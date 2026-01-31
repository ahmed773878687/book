import 'dart:io';
import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:book_shelf/app/data/repositories/book_repository.impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class BookController extends GetxController {
  final BookRepository _bookRepository = BookRepository();
  final SessionManager _sessionManager = Get.find();

  final isLoading = true.obs;
  final books = <Map<String, dynamic>>[].obs;
  final categories = <Map<String, dynamic>>[].obs;
  final searchQuery = ''.obs;
  final statusFilter = 'all'.obs;
  final filteredBooks = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();

    ever(searchQuery, (_) => _filterBooks());
    ever(statusFilter, (_) => _filterBooks());

    /// ✅ التصحيح هنا
  }

  Future<void> _initializeData() async {
    await fetchCategories();
    await fetchBooks();
  }

  Future<void> fetchCategories() async {
    try {
      categories.value = await _bookRepository.getCategories();
    } catch (e) {
      debugPrint('Error fetching categories: $e');
    }
  }

  Future<void> fetchBooks() async {
    try {
      isLoading.value = true;
      books.value = await _bookRepository.getAllBooks();
      _filterBooks();
    } catch (e) {
      Get.snackbar('error'.tr, 'Error fetching books.');
    } finally {
      isLoading.value = false;
    }
  }

  void _filterBooks() {
    final query = searchQuery.value.toLowerCase().trim();
    final filterCode = statusFilter.value;

    var tempList = books.toList();

    if (filterCode != 'all') {
      tempList =
          tempList.where((b) => b['categoryCode'] == filterCode).toList();
    }

    if (query.isNotEmpty) {
      tempList = tempList.where((book) {
        return book['title']
            .toString()
            .toLowerCase()
            .contains(query) ||
            book['author']
                .toString()
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    filteredBooks.value = tempList;
  }

  void updateSearchQuery(String query) => searchQuery.value = query;

  Future<void> addBook({
    required String title,
    required String author,
    required int categoryId,
    File? pdfFile,
  }) async {
    try {
      final authorId = _sessionManager.userId;
      if (authorId == null) return;

      String? filePath;

      if (pdfFile != null) {
        final dir = await getApplicationDocumentsDirectory();
        final fileName = pdfFile.path.split('/').last;
        final savedFile = await pdfFile.copy('${dir.path}/$fileName');
        filePath = savedFile.path;
      }

      await _bookRepository.addBook(
        title: title,
        author: author,
        categoryId: categoryId,
        authorId: authorId,
        filePath: filePath,
      );

      Get.back();
      Get.snackbar(
        'success'.tr,
        'book_added_success'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      fetchBooks();
    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    }
  }

  Future<void> updateBook(Map<String, dynamic> bookData) async {
    try {
      await _bookRepository.updateBook(bookData);

      /// ✅ التصحيح هنا
      Get.offAllNamed('/home');

      Get.snackbar(
        'success'.tr,
        'book_updated_success'.tr,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      fetchBooks();
    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    }
  }

  Future<void> deleteBook(int bookId) async {
    try {
      await _bookRepository.deleteBook(bookId);

      /// ✅ التصحيح هنا
      Get.offAllNamed('/home');

      fetchBooks();
    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    }
  }

  Future<void> saveBookToDevice(String filePath, String bookTitle) async {
    if (!await Permission.storage.request().isGranted) {
      Get.snackbar(
        'error'.tr,
        'permission_denied'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final sourceFile = File(filePath);
      final directory = await getExternalStorageDirectory();

      if (directory == null) return;

      final fileName =
          '${bookTitle.replaceAll(' ', '_')}_${DateTime.now().millisecondsSinceEpoch}.pdf';

      final newFile =
      await sourceFile.copy('${directory.path}/$fileName');

      Get.snackbar(
        'success'.tr,
        'file_saved_to'.tr.replaceAll('@path', newFile.path),
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        'failed_to_save'.tr,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
