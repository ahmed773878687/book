import 'package:book_shelf/app/presentation/controllers/auth/login_controller.dart';
import 'package:book_shelf/app/presentation/pages/auth/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('login'.tr, style: GoogleFonts.cairo(fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 40),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(labelText: 'email'.tr, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: const Icon(Icons.email_outlined)),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || !GetUtils.isEmail(v)) ? 'Please enter a valid email' : null,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(labelText: 'password'.tr, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: const Icon(Icons.lock_outline_rounded)),
                    obscureText: true,
                    validator: (v) => (v == null || v.isEmpty) ? 'Please enter a password' : null,
                  ),
                  const SizedBox(height: 40),
                  Obx(() => ElevatedButton(
                        onPressed: controller.isLoading.value ? null : () {
                          if (formKey.currentState!.validate()) {
                            controller.loginUser(email: emailController.text.trim(), password: passwordController.text.trim());
                          }
                        },
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        child: controller.isLoading.value
                            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : Text('login'.tr, style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold)),
                      )),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () => Get.to(() => const RegisterScreen()),
                    child: Text('create_account'.tr, style: GoogleFonts.cairo(fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
