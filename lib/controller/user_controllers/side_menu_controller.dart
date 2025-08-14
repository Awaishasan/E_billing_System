import 'dart:async';

import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:e_billing_system/models/menu_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart';

import '../adminControllers/notifiaction_manage_controller.dart';

class SideMenuController extends  GetxController{
  int selectedIndex =0;
  Timer? _hoverTimer;

  final menu = <MenuModel>[
    MenuModel(icon: Icons.home, title: "Dashboard"),
    //MenuModel(icon: Icons.person, title: "Profile"),
    MenuModel(icon: Icons.payment, title: "Payment"),
    MenuModel(icon: Icons.message, title: "Complaint"),
    MenuModel(icon: Icons.logout, title: "SignOut"),
  ];


  void onChange(int index){
    selectedIndex = index;
    update();

  }



  Future<void> showComplaintDialog(BuildContext context, ) async{
    final TextEditingController complaintController = TextEditingController();



    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Send Complaint"),
          content: SizedBox(
            width: 500,
            height: 250,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Write your complaint below:"),
                const SizedBox(height: 10),
                TextFormField(
                  controller: complaintController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: InputDecoration(
                    hintText: "Type your message...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async{
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async{
                final message = complaintController.text.trim();
                if (message.isEmpty) {
                  Get.snackbar("Error", "Please write a complaint.");
                } else {
                  // TODO: Save to database or send to admin
                  final box = GetStorage();
                  final customerId = box.read('customerId');
                  final db =  await DBHelper.getInstance.getDB();
                  await db.insert("complaints", {
                   'customer_Id':customerId,
                   'COMPLAIN_MESSAGE': message,
                    'CREATE_At': DateTime.now().toIso8601String(),
                  });
                  print("All complaints after insert: ${await db.query('complaints')}");



                  print("Complaint submitted: $message");
                  Get.snackbar("Success", "Your complaint has been sent.",backgroundColor: Colors.white,duration: Duration(seconds: 1));
                  Navigator.pop(context);
                }
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

}