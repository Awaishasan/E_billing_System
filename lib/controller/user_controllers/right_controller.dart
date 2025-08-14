import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../dataLocal/db_connection.dart';

class RightController extends GetxController {
  List<Map<String, dynamic>> notifications = [];

  Future<void> loadNotifications(String userEmail) async {
    final db = await DBHelper.getInstance.getDB();
    notifications = await db.query(
      "notifications",
      where: "customer_email = ?",
      whereArgs: [userEmail],
      orderBy: "created_at DESC",
    );
    update();
  }

  void showNotificationsDialog(
    BuildContext context,
    List<Map<String, dynamic>> notifications,
  )
  {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Notifications"),
          content: SizedBox(
            width: 300,
            height: 400,
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notif = notifications[index];
                return ListTile(
                  leading: Icon(Icons.receipt_long),
                  title: Text(notif['message']),
                  subtitle: Text(notif['created_at']),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
