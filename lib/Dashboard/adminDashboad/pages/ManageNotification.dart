import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/adminControllers/notifiaction_manage_controller.dart';

class Managenotification extends StatelessWidget {
  Managenotification({super.key});
  final controller = Get.put(NotificationManage());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification", style: TextStyle(color: Colors.black)),
        automaticallyImplyLeading: false,
      ),
      body: GetBuilder<NotificationManage>(
        builder: (_) {
          if (controller.complaint.isEmpty) {
            return const Center(child: Text("No complaints found."));
          }
          return RefreshIndicator(
            onRefresh: () => controller.fetchComplaints(),
            child: ListView.builder(
              itemCount: controller.complaint.length,
              itemBuilder: (context, index) {
                final complaint = controller.complaint[index];
                final isSelected = controller.selectedComplaintIndex == index;

                return GestureDetector(
                  onTap: () => controller.selectComplaint(index),
                  child: Card(
                    elevation: 2,
                    margin: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.person),
                          title: Text("Customer ID: ${complaint['customer_Id']}"),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(complaint['COMPLAIN_MESSAGE']),
                              const SizedBox(height: 5),
                              Text(
                                "Submitted on: ${complaint['CREATE_At']}",
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () async {
                                final confirmed = await Get.dialog(
                                  AlertDialog(
                                    title: const Text("Confirm Delete"),
                                    content: const Text("Are you sure you want to delete this complaint?"),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Get.back(result: false),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () => Get.back(result: true),

                                        child: const Text("Delete"),
                                      ),
                                    ],
                                  ),
                                );
                                await controller.deleteComplaint(
                                    complaint['complaint_id']);
                              },
                              child: const Text("Delete Complaint"),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}