import 'package:e_billing_system/controller/user_controllers/right_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/signIn_controller.dart';

class SigninScreen extends StatelessWidget {
  SigninScreen({super.key});
  final controller = Get.find<signInController>();

  final _formKey = GlobalKey<FormState>();

  bool isSelected = true;



  @override
  Widget build(BuildContext context) {
    return GetBuilder<signInController>(
      init: signInController(),
      dispose: (state)=> state.dispose(),
      builder: (_) {
        return Scaffold(
          body: Form(
            key: _formKey,
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Container(
                      height: double.infinity,
                      width: double.infinity,
                      decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.grey,Colors.blueGrey])),
                      child: Center(child: Icon(Icons.electric_bolt, size: 100)),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                      child: Container(
                        height: double.infinity,
                        width: double.infinity, // 50% of screen

                        decoration: BoxDecoration(color: Colors.white,
                        borderRadius: BorderRadius.circular(20)
                        ),

                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 20,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "E Billing System",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),
                                ),
                                Text(
                                  "------------------------------------------------------------",
                                ),

                                // selected role button-------------------------- //
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        controller.choseRole("user");
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(right: 8),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              controller.selectedRole == 'user'
                                                  ? Colors.grey.shade300
                                                  : Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          "user",
                                          style: TextStyle(
                                            color:
                                                controller.selectedRole == 'user'
                                                    ? Colors.black
                                                    : Colors.grey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    GestureDetector(
                                      onTap: () {

                                          controller.choseRole("admin");

                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color:
                                              controller.selectedRole == 'admin'
                                                  ? Colors.grey.shade300
                                                  : Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          "admin",
                                          style: TextStyle(
                                            color:
                                                controller.selectedRole == 'admin'
                                                    ? Colors.black
                                                    : Colors.grey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: Get.height * .1),
                                Text("Sign in", style: TextStyle(fontSize: 30)),
                                Text(
                                  "With your billing system",
                                  style: TextStyle(fontSize: 20),
                                ),

                                SizedBox(height: 30),
                                // text field for from --------------
                                TextFormField(
                                       controller: controller.emailController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'your Email',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter your Email";
                                    }
                                    if (!value.contains('@')) {
                                      return "please Enter valid email";
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 25),

                                TextFormField(
                                  controller: controller.passwordController,
                                  obscureText: controller.isPasswordHidden,

                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        controller.toggelPassword();
                                      },
                                      icon: Icon(
                                        controller.isPasswordHidden
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                    ),
                                    border: OutlineInputBorder(),
                                    hintText: 'your Password',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Enter Your Password";
                                    }
                                    return null;
                                  },
                                ),

                                SizedBox(height: 40),

                                // sign in button--------------------
                                GestureDetector(
                                  onTap: () {
                                    if (_formKey.currentState!.validate()){
                                      controller.loginUser();

                                      //RightController().loadNotifications(userEmail);



                                    }

                                  },
                                  child: Container(
                                    height: 50,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "sign in",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                GestureDetector(
                                  onTap: () {
                                    controller.gotoSignUPScreen();
                                  },
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "Don't have an account?",
                                          style: TextStyle(color: Colors.black),
                                        ),
                                        TextSpan(
                                          text: " Sign up here",
                                          style: TextStyle(
                                            color: Colors.blue.shade900,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
