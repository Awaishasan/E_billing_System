import 'dart:async';

import 'package:e_billing_system/contant/Router.dart';
import 'package:e_billing_system/controller/user_controllers/side_menu_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart';

import '../Dashboard/userDashboard/history_screen.dart';
import '../Dashboard/userDashboard/payment_screen.dart';
import '../Dashboard/userDashboard/profile_screen.dart';
import '../Dashboard/userDashboard/userHomeScreen.dart';
import '../controller/user_controllers/payment_controller.dart';
import '../userAuthentication/signin_Screen.dart';

class SideMenuWidget extends StatelessWidget {
  SideMenuWidget({super.key});

  final controller = Get.put(SideMenuController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SideMenuController>(
      builder: (_) {
        return Container(
          width: 250,

          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 90),
          child: ListView.builder(
            itemCount: controller.menu.length,
            itemBuilder: (context, index) => buildMenuEntity(controller, index,context),
          ),
        );
      },
    );
  }





  Widget buildMenuEntity(SideMenuController data, int index,BuildContext context) {
    final isSelected = controller.selectedIndex == index;
    return GestureDetector(
      onTap: () {
        final box = GetStorage();
        final loggedInCustomerId = box.read('customerId');
        controller.onChange(index);
        switch (index) {
          case 0:
            Get.toNamed(AppRouter.userDashboard);
            break;
          // case 1:
          //   Get.toNamed(AppRouter.profileScreen);
          //   break;
          case 1:
            if (loggedInCustomerId != null) {
              Get.toNamed(
                AppRouter.paymentScreen,
                arguments: {'customerId': loggedInCustomerId},
              );
            } else {
              Get.snackbar("Error", "User not logged in");
            }
            break;
          case 2:
            controller.showComplaintDialog(context);



            break;
          case 3:
            Get.defaultDialog(
              title: "Confirm Logout",
              middleText: "Are you sure you want to logout?",
              textCancel: "No",
              textConfirm: "Yes",
              confirmTextColor: Colors.white,
              onConfirm: () {
                Get.toNamed(AppRouter.signinScreen);
                ;
              },
              onCancel: () {},
            );
            break;
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.grey : Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),

        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Icon(
                data.menu[index].icon,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
            SizedBox(height: 10),

            Text(
              data.menu[index].title,
              style: TextStyle(
                fontSize: 16,
                color: isSelected ? Colors.black : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
