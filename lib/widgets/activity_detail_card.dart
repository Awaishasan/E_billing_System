import 'package:e_billing_system/controller/user_controllers/activity_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'activity_card_widget.dart';

class ActivityDetailCard extends StatelessWidget {
  ActivityDetailCard({super.key});

  final controller = Get.put(ActivityController());

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: ScrollPhysics(),
      itemCount: controller.ActivityData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 100,
        mainAxisSpacing: 20.0,
      ),
      itemBuilder: (context, index) => ActivityCardWidget(child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 80,
                width: 80,
                child: Image.asset(controller.ActivityData[index].image,)),
            Padding(
              padding: const EdgeInsets.only(top: 15,bottom: 4),
              child: Text(controller.ActivityData[index].value,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xffffffff),
                fontWeight: FontWeight.w600
              ),),
            ),
            Text(controller.ActivityData[index].title,style: TextStyle(
              fontSize: 13,
              color: Colors.white,
              fontWeight: FontWeight.normal

            ),)

          
        ],),
      )),
    );
  }
}
