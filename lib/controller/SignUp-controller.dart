import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../contant/Router.dart';

class SignUpController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordHidden = true;

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void gotoSignInScreen() {
    Get.toNamed(AppRouter.signinScreen);
  }

  void toggelPassword() {
    isPasswordHidden = !isPasswordHidden;
    update();
  }

  Future<void> registerUser() async {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty || phone.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }
    try {
      await DBHelper.getInstance.insertUser({
        DBHelper.USER_NAME: name,
        DBHelper.USER_PHONE: phone,
        DBHelper.USER_EMAIL: email,
        DBHelper.USER_PASSWORD: password,
        DBHelper.USER_ROLE: "user",
      });
      Get.snackbar("Success", "user Register Successfully");
      gotoSignInScreen();
    } catch (e) {
      if (e.toString().contains("UNIQUE constraint failed ")) {
        Get.snackbar("Error", "Email should be unique");
      } else {

        Get.snackbar(
          "Error",
          "something went wrong :$e",
          titleText: Text(
            "Error",
            style: TextStyle(color: CupertinoColors.black),
          ),
          messageText: Text(
            "something went wrong :$e",
            style: TextStyle(color: Colors.black),
          ),
        );
      }
    }
  }
}
