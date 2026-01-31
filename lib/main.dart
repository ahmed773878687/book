import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:book_shelf/app/core/theme/app_theme.dart';
import 'package:book_shelf/app/core/translations/app_translations.dart';
import 'package:book_shelf/app/presentation/pages/auth/login_screen.dart';
import 'package:book_shelf/app/presentation/pages/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(SessionManager());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<SessionManager>(
      builder: (session) {
        return GetMaterialApp(
          title: 'Public Library',
          debugShowCheckedModeBanner: false,
          
          translations: AppTranslations(),
          locale: const Locale('ar'),
          fallbackLocale: const Locale('en'),

          theme: AppTheme.darkTheme, // تم التعديل لاستخدام السمة الغامقة دائماً
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark, // تم التعديل ليكون الوضع الغامق هو الافتراضي

          home: session.isLoggedIn ? const HomeScreen() : const LoginScreen(),
        );
      },
    );
  }
}
