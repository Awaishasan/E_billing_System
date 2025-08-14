import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/images.dart';
import '../../controller/signIn_controller.dart';
import '../../contant/Router.dart';

import '../controller/adminControllers/adminController.dart';


class NavigaterBar extends StatelessWidget {
  NavigaterBar({Key? key}) : super(key: key);

  final Admin_controller adminController = Get.put(Admin_controller());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<Admin_controller>(
      builder: (controller) {
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: controller.currentIndex,
                onDestinationSelected: (int index) {
                  controller.changePage(index);
                },
                leading: CircleAvatar(

                  child:
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: 0.9,
                              blurRadius: 6,
                              color: Colors.blue.shade400

                            )
                          ]
                        ),
                        child: Image.asset(mainLogo),
                      ),


                ),
                trailing: Expanded(child: IconButton(onPressed: (){
                  Get.toNamed(AppRouter.signinScreen);
                }, icon: Icon(Icons.logout))),
                  

                labelType: NavigationRailLabelType.all,
                selectedIconTheme: const IconThemeData(color: Colors.blue, size: 25),
                selectedLabelTextStyle: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
                unselectedIconTheme: const IconThemeData(color: Colors.grey),
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.dashboard_customize_outlined),
                    label: Text("Dashboard"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.attach_money_outlined),
                    label: Text("Billing"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.add_box_rounded),
                    label: Text("Tariff"),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.notifications),
                    label: Text("Notification"),
                  ),
                ],
              ),
              const VerticalDivider(width: 6,thickness: 2,),
              Expanded(
                child: controller.pages[controller.currentIndex],
              ),
            ],
          ),
        );
      },
    );
  }
}
