import 'package:e_billing_system/contant/Router.dart';
import 'package:e_billing_system/widgets/side_menu_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/dashboard_widget.dart';
import '../../widgets/right_bar_widget.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
        body: SafeArea(child: Row(children: [
      Expanded(
        flex: 2,
          child: SizedBox(
            child: SideMenuWidget(),
          )),
      Expanded(
          flex: 7,
          child:SizedBox(

            child: DashboardWidget(),
          )),
      Expanded(
        flex: 3,
          child:SizedBox(
            child: RightBarWidget(),
          )),
    ]))
    );
  }
}
