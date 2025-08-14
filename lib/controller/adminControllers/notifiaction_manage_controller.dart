import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:get/get.dart';

class NotificationManage extends GetxController {
  List<Map<String, dynamic>> complaint = [];
  int? selectedComplaintIndex; // Track which complaint is selected for deletion

  @override
  void onInit() {
    super.onInit();
    fetchComplaints();
  }

  Future<void> fetchComplaints() async {
    try {
      final db = await DBHelper.getInstance.getDB();
      final result = await db.query('complaints', orderBy: 'CREATE_At DESC');
      print("Fetched complaints: $result");
      complaint = result;
      selectedComplaintIndex = null; // Reset selection when refreshing
      update();
    } catch (e) {
      print("Error fetching complaints: $e");
    }
  }

  void selectComplaint(int index) {
    selectedComplaintIndex = index;
    update();
  }

  Future<void> deleteComplaint(int id) async {
    try {
      final db = await DBHelper.getInstance.getDB();
      await db.delete(
        "complaints",
        where: "complaint_id = ?",
        whereArgs: [id],
      );
      await fetchComplaints(); // Refresh the list after deletion
      Get.snackbar("Success", "Complaint deleted successfully");
    } catch (e) {
      print("Cannot delete complaint: $e");
      Get.snackbar("Error", "Failed to delete complaint");
    }
  }
}