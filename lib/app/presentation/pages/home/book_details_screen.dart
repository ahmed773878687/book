import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:book_shelf/app/presentation/controllers/home/book_controller.dart';
import 'package:book_shelf/app/presentation/pages/home/edit_book_screen.dart';
import 'package:book_shelf/app/presentation/pages/home/pdf_viewer_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class BookDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> book;
  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final session = Get.find<SessionManager>();
    final controller = Get.find<BookController>();
    final isOwner = session.userId == book['author_id'];

    return Scaffold(
      appBar: AppBar(
        title: Text('book_details'.tr),
        actions: isOwner
            ? [
                IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => Get.to(() => EditBookScreen(book: book))),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => _showDeleteDialog(context, controller),
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 250,
                width: 180,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.book, size: 100),
              ),
            ),
            const SizedBox(height: 32),
            Text(book['title'], style: GoogleFonts.cairo(fontSize: 28, fontWeight: FontWeight.bold)),
            Text('by_author'.trParams({'author': book['author']}), style: GoogleFonts.cairo(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (book['file_path'] != null) {
                        Get.to(() => PdfViewerScreen(title: book['title'], filePath: book['file_path']));
                      } else {
                        Get.snackbar('info'.tr, 'no_file_associated'.tr);
                      }
                    },
                    icon: const Icon(Icons.menu_book_rounded),
                    label: Text('read_now'.tr),
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (book['file_path'] != null) {
                        controller.saveBookToDevice(book['file_path'], book['title']);
                      } else {
                        Get.snackbar('info'.tr, 'no_file_associated'.tr);
                      }
                    },
                    icon: const Icon(Icons.download_rounded),
                    label: Text('save'.tr),
                    style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, BookController controller) {
    Get.dialog(
      AlertDialog(
        title: Text('delete_book'.tr),
        content: Text('delete_confirm'.tr),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('cancel'.tr)),
          TextButton(
            onPressed: () => controller.deleteBook(book['id']),
            child: Text('delete_book'.tr, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
