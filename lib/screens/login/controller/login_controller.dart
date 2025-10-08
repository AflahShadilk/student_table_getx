import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studenttablegetx/screens/login/model/user_model.dart';
import 'package:studenttablegetx/main.dart';
import 'package:studenttablegetx/screens/students/student_list.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      final isValid = AppUsers.any((user) =>
          user.username == username && user.password == password);

      if (isValid) {
        final pref = await SharedPreferences.getInstance();
        await pref.setBool(saveKey, true);

        Get.snackbar(
          'Success',
          'Logged in successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.off(() =>  Liststudents());
      } else {
        Get.snackbar(
          'Error',
          'Invalid credentials',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
