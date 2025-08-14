import 'package:e_billing_system/contant/Router.dart';
import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class signInController extends GetxController {
  bool isPasswordHidden = true;
  String selectedRole = 'user';

  String? userEmail;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void disposeController() {
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    disposeController();
    super.onClose();
  }

  void choseRole(String role) {
    selectedRole = role;
    update();
  }

  void signin(String email, String password) {
    if (selectedRole == 'admin') {
      userEmail = email;
      Get.snackbar("Login", "Logged as admin");
      gotoAdminScreen();
    } else {
      Get.snackbar("Login", "Logged as user");
      gotoHomeScreen();
    }
  }

  void gotoSignUPScreen() {
    Get.toNamed(AppRouter.signupScreen);
  }

  void gotoHomeScreen() {
    Get.toNamed(AppRouter.userDashboard);
  }

  void gotoAdminScreen() {
    Get.toNamed(AppRouter.adminDashboard);
  }

  void toggelPassword() {
    isPasswordHidden = !isPasswordHidden;
    update();
  }

  /*Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(

          "Error", "email and password required");
      return;
    }
    try {
      final db = await DBHelper.getInstance.getDB();
      final result = await db.query(
        DBHelper.REGISTER_USER,
        where:
            "${DBHelper.USER_EMAIL} = ? AND ${DBHelper.USER_PASSWORD} = ? AND ${DBHelper.USER_ROLE} =? ",
        whereArgs: [email, password, selectedRole],


      );
      print("All users: $result");

      if (result.isNotEmpty) {

        if (selectedRole == 'admin') {
          Get.snackbar("Success", "Welcome Admin");


          gotoAdminScreen();
        } else {
          Get.snackbar("Success", "Welcome User");
          gotoHomeScreen();
        }
      } else {
        Get.snackbar("Error", "Invalid credentials or role");
      }


    } catch (e) {
      Get.snackbar("Error", "Login failed: $e");
    }
  }*/
  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Email and password are required");
      return;
    }

    try {
      final db = await DBHelper.getInstance.getDB();
      final result = await db.query(
        DBHelper.REGISTER_USER,
        where:
            "${DBHelper.USER_EMAIL} = ? AND ${DBHelper.USER_PASSWORD} = ? AND ${DBHelper.USER_ROLE} = ?",
        whereArgs: [email, password, selectedRole],
      );

      print("All users: $result");

      if (result.isNotEmpty) {
        final box = GetStorage();

        if (selectedRole == 'admin') {
          Get.snackbar("Success", "Welcome Admin");
          gotoAdminScreen();
        } else {
          //  Get customerId from DB and store it
          final customerResult = await db.query(
            DBHelper.CUSTOMER,
            where: "${DBHelper.CUSTOMER_EMAIL} = ?",
            whereArgs: [email],
          );

          if (customerResult.isNotEmpty) {
            final customerId = customerResult.first[DBHelper.CUSTOMER_ID];
            print("Customer ID: $customerId");

            box.write('customerId', customerId);
            box.write("userEmail", email); //  Save to GetStorage

            Get.snackbar("Success", "Welcome User");
            gotoHomeScreen();
          } else {
            Get.snackbar(
              "Error",
              "No matching customer found.",
              duration: Duration(seconds: 1),
            );
          }
        }
      } else {
        Get.snackbar("Error", "Invalid credentials or role");
      }
    } catch (e) {
      Get.snackbar("Error", "Login failed: $e", duration: Duration(seconds: 1));
    }
  }
}
