import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/user_controllers/right_controller.dart';

class RightBarWidget extends StatelessWidget {
  RightBarWidget({super.key});

  final controller = Get.put(RightController());
  Timer? _hoverTimer;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RightController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.topRight,
                  child:MouseRegion(
                    onEnter: (_) {
                      _hoverTimer = Timer(Duration(milliseconds: 500), () {
                        controller.showNotificationsDialog(context, controller.notifications);
                      });
                    },
                    onExit: (_) {
                      _hoverTimer?.cancel();
                    },
                    child: Icon(Icons.notifications,color: Colors.white,),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
