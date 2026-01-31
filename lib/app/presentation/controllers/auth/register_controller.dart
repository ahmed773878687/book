import 'package:book_shelf/app/data/repositories/auth_repository.impl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final isLoading = false.obs;

  Future<void> registerUser({required String name, required String email, required String password, required String role}) async {
    try {
      isLoading.value = true;
      if (await _authRepository.isEmailTaken(email)) {
        Get.snackbar('error'.tr, 'email_taken'.tr, backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }
      await _authRepository.register(name: name, email: email, password: password, role: role);
      Get.back();
      Get.snackbar('success'.tr, 'register_success'.tr, backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar('error'.tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
