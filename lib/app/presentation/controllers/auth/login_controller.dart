import 'package:book_shelf/app/core/services/session_manager.dart';
import 'package:book_shelf/app/data/repositories/auth_repository.impl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final SessionManager _sessionManager = Get.find();
  final isLoading = false.obs;

  Future<void> loginUser({required String email, required String password}) async {
    try {
      isLoading.value = true;
      final user = await _authRepository.login(email, password);
      if (user != null) {
        await _sessionManager.login(user['id'], user['name'], user['role']);
        Get.snackbar('success'.tr, 'login_success'.tr.replaceAll('@name', user['name']), backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar('error'.tr, 'login_failed'.tr, backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
