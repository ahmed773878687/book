import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Get.find<SessionManager>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(session.userName ?? ''),
              subtitle: Text(session.userRole == 'writer' ? 'writer'.tr : 'reader'.tr),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Language / اللغة'),
            trailing: Text(Get.locale?.languageCode == 'ar' ? 'العربية' : 'English'),
            onTap: () {
              if (Get.locale?.languageCode == 'ar') {
                Get.updateLocale(const Locale('en'));
              } else {
                Get.updateLocale(const Locale('ar'));
              }
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text('logout'.tr, style: const TextStyle(color: Colors.red)),
            onTap: () => _showLogoutDialog(context, session),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, SessionManager session) {
    Get.dialog(
      AlertDialog(
        title: Text('logout'.tr),
        content: Text('logout_confirm'.tr),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('cancel'.tr)),
          TextButton(
            onPressed: () {
              session.logout();
              Get.offAllNamed('/'); // Or navigate to login
            },
            child: Text('logout'.tr, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
