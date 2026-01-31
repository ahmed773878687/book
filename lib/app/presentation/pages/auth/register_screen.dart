import 'package:book_shelf/app/presentation/controllers/auth/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final selectedRole = 'reader'.obs;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('create_account'.tr, style: GoogleFonts.cairo(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 40),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: 'name'.tr, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), prefixIcon: const Icon(Icons.person_outline)),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
                ),
                const SizedBox(height: 20),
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
                  validator: (v) => (v == null || v.length < 6) ? 'Password must be at least 6 characters' : null,
                ),
                const SizedBox(height: 24),
                Text('register_as'.tr, style: GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Obx(() => SegmentedButton<String>(
                      style: SegmentedButton.styleFrom(side: BorderSide(color: Theme.of(context).colorScheme.outline.withOpacity(0.5)), padding: const EdgeInsets.symmetric(vertical: 12)),
                      segments: <ButtonSegment<String>>[
                        ButtonSegment<String>(value: 'reader', label: Text('reader'.tr, style: GoogleFonts.cairo()), icon: const Icon(Icons.chrome_reader_mode_outlined)),
                        ButtonSegment<String>(value: 'writer', label: Text('writer'.tr, style: GoogleFonts.cairo()), icon: const Icon(Icons.edit_note_rounded)),
                      ],
                      selected: {selectedRole.value},
                      onSelectionChanged: (Set<String> newSelection) => selectedRole.value = newSelection.first,
                    )),
                const SizedBox(height: 40),
                Obx(() => ElevatedButton(
                      onPressed: controller.isLoading.value ? null : () {
                        if (formKey.currentState!.validate()) {
                          controller.registerUser(name: nameController.text.trim(), email: emailController.text.trim(), password: passwordController.text.trim(), role: selectedRole.value);
                        }
                      },
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: controller.isLoading.value
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : Text('register'.tr, style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold)),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
