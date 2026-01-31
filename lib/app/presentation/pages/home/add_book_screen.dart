import 'dart:io';
import 'package:book_shelf/app/presentation/controllers/home/book_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AddBookScreen extends StatelessWidget {
  const AddBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BookController>();
    final titleController = TextEditingController();
    final authorController = TextEditingController();
    final selectedCategoryId = Rxn<int>();
    final selectedFile = Rxn<File>();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: Text('add_new_book'.tr)),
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
                    onChanged: (val) => selectedCategoryId.value = val,
                    validator: (v) => v == null ? 'Required' : null,
                  )),
              const SizedBox(height: 30),
              Obx(() => ListTile(
                    shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(8)),
                    leading: const Icon(Icons.picture_as_pdf_outlined),
                    title: Text(selectedFile.value == null ? 'choose_book_file'.tr : 'file_selected'.tr),
                    subtitle: selectedFile.value != null ? Text(selectedFile.value!.path.split('/').last) : null,
                    trailing: const Icon(Icons.attach_file),
                    onTap: () async {
                      FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
                      if (result != null) selectedFile.value = File(result.files.single.path!);
                    },
                  )),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.addBook(
                      title: titleController.text.trim(),
                      author: authorController.text.trim(),
                      categoryId: selectedCategoryId.value!,
                      pdfFile: selectedFile.value,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Text('publish_book'.tr, style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

