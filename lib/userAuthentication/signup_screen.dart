import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

import '../controller/SignUp-controller.dart';
import '../controller/signIn_controller.dart';

class SignupScreen extends StatelessWidget {
   SignupScreen({super.key});

   final _formKey = GlobalKey<FormState>();

  final controller = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      init: SignUpController(),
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
                      padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 30),
                      child: Container(
                        height: double.infinity,
                        width: double.infinity,


                        decoration: BoxDecoration(color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        ),
                        child: Scrollbar(
                          thickness: 10,
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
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

                                  SizedBox(height: Get.height * .1),
                                  Text("Sign up", style: TextStyle(fontSize: 30)),
                                  Text(
                                    "With your billing system",
                                    style: TextStyle(fontSize: 20,),
                                  ),


                                  SizedBox(height: 30),
                                  TextFormField(
                                     controller: controller.nameController,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(),
                                      hintText: 'Name',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter your Name";
                                      }
                                      if (value.length<3) {
                                        return "please Enter Valid Name";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(height: 25,),
                                  TextFormField(
                                    controller: controller.phoneController,
                                    decoration: InputDecoration(

                                      border: OutlineInputBorder(),
                                      hintText: 'Phone',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter your Phone";
                                      }
                                      if (value.length<11 && value.length>11) {
                                        return "please Enter Valid Name";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(height: 25,),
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
                                        icon:  Icon(controller.isPasswordHidden ? Icons.visibility_off : Icons.visibility) ,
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
                                  GestureDetector(
                                    onTap: () {
                                      if (_formKey.currentState!.validate()){
                                        controller.registerUser();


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
                                          "sign up",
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
                                      controller.gotoSignInScreen();

                                    },
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "already have an account?",
                                            style: TextStyle(color: Colors.black),
                                          ),
                                          TextSpan(
                                            text: " Sign in instead",
                                            style: TextStyle(color: Colors.blue.shade900),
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
