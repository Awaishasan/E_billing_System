import 'dart:io';

import 'package:e_billing_system/contant/Router.dart';
import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:e_billing_system/userAuthentication/signin_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';



import 'Dashboard/adminDashboad/pages/Dashbaord.dart';
import 'contant/verticalNavigaterBar.dart';
import 'controller/SignUp-controller.dart';
import 'controller/adminControllers/adminController.dart';
import 'controller/adminControllers/customerController.dart';
import 'controller/adminControllers/dashbaordController.dart';
import 'controller/signIn_controller.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
 //await DBHelper.getInstance.deleteDatabaseFile();

   await GetStorage.init();


  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }



  Get.put(signInController());
  Get.put(SignUpController());
  Get.put(Admin_controller());

  Get.put(DashboardController());

  runApp(const MyApp());




}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: AppRouter.route,

      debugShowCheckedModeBanner: false,

      home: SigninScreen(),
    );
  }
}
