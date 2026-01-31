import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:book_shelf/app/presentation/controllers/home/book_controller.dart';
import 'package:book_shelf/app/presentation/pages/home/add_book_screen.dart';
import 'package:book_shelf/app/presentation/pages/home/book_details_screen.dart';
import 'package:book_shelf/app/presentation/pages/home/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookController());
    final session = Get.find<SessionManager>();

    return Scaffold(
      appBar: AppBar(
        title: Text('my_library'.tr),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () => Get.to(() => const SettingsScreen())),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: controller.updateSearchQuery,
              decoration: InputDecoration(
                hintText: 'search_hint'.tr,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Obx(() => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _buildFilterChip('all', 'filter_all'.tr, controller),
                    ...controller.categories.map((cat) => _buildFilterChip(cat['code'], Get.locale?.languageCode == 'ar' ? cat['name_ar'] : cat['name_en'], controller)),
                  ],
                ),
              )),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
              if (controller.filteredBooks.isEmpty) return Center(child: Text('no_results_found'.tr));
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 16, mainAxisSpacing: 16),
                itemCount: controller.filteredBooks.length,
                itemBuilder: (context, index) {
                  final book = controller.filteredBooks[index];
                  return GestureDetector(
                    onTap: () => Get.to(() => BookDetailsScreen(book: book)),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: Container(color: Theme.of(context).primaryColor.withOpacity(0.1), child: const Center(child: Icon(Icons.book, size: 50)))),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(book['title'], style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                                Text(book['author'], style: Theme.of(context).textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: session.userRole == 'writer'
          ? FloatingActionButton.extended(onPressed: () => Get.to(() => const AddBookScreen()), label: Text('add_book'.tr), icon: const Icon(Icons.add))
          : null,
    );
  }

  Widget _buildFilterChip(String code, String label, BookController controller) {
    return Obx(() => Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: FilterChip(
            label: Text(label),
            selected: controller.statusFilter.value == code,
            onSelected: (val) => controller.statusFilter.value = code,
          ),
        ));
  }
}
