import 'package:book_shelf/app/presentation/controllers/home/book_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class EditBookScreen extends StatelessWidget {
  final Map<String, dynamic> book;
  const EditBookScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookController>();
    final titleController = TextEditingController(text: book['title']);
    final authorController = TextEditingController(text: book['author']);
    final selectedCategoryId = (book['category_id'] as int).obs;
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: Text('edit_book'.tr)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(labelText: 'book_title'.tr, border: const OutlineInputBorder()),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: authorController,
                decoration: InputDecoration(labelText: 'author_name'.tr, border: const OutlineInputBorder()),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              Obx(() => DropdownButtonFormField<int>(
                    decoration: InputDecoration(labelText: 'category'.tr, border: const OutlineInputBorder()),
                    value: selectedCategoryId.value,
                    items: controller.categories.map((cat) {
                      return DropdownMenuItem<int>(
                        value: cat['id'],
                        child: Text(Get.locale?.languageCode == 'ar' ? cat['name_ar'] : cat['name_en']),
                      );
                    }).toList(),
                    onChanged: (val) => selectedCategoryId.value = val!,
                  )),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.updateBook({
                      'id': book['id'],
                      'title': titleController.text.trim(),
                      'author': authorController.text.trim(),
                      'category_id': selectedCategoryId.value,
                    });
                  }
                },
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Text('save'.tr, style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
