import 'package:e_billing_system/Dashboard/adminDashboad/pages/Dashbaord.dart';
import 'package:e_billing_system/Dashboard/adminDashboad/pages/ManageHistory.dart';
import 'package:e_billing_system/Dashboard/adminDashboad/pages/ManageNotification.dart';
import 'package:e_billing_system/Dashboard/adminDashboad/pages/manageComplaint.dart';
import 'package:e_billing_system/contant/Router.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../Dashboard/adminDashboad/dashBoardPanel/addBilling.dart';
import '../../Dashboard/adminDashboad/dashBoardPanel/addTarif.dart';




class Admin_controller extends GetxController {
  int currentIndex = 0;


  List<Widget> pages = [
    DashbaordAdmin(),
    BillScreen(),
    TariffScreen(),
    Managenotification(),
  ];



  void changePage(int index) {
    currentIndex = index;
    update();
  }

  void changeSate(int index) {
    currentIndex = index;
    update();
  }

  void logout() {
    currentIndex == -1;
    update();

    Get.toNamed(AppRouter.signinScreen);
  }
}
