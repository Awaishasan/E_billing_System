import 'package:e_billing_system/controller/signIn_controller.dart';
import 'package:get/get.dart';
import 'package:e_billing_system/dataLocal/db_connection.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sqflite/sqflite.dart';

import '../../userAuthentication/signin_Screen.dart';
import '../signIn_controller.dart';

class PaymentController extends GetxController {
  List<Map<String, dynamic>> userBills = [];
  List<Map<String, dynamic>> paymentHistory = [];
  int payedBill = 0;


  int loggedInCustomerId;
  bool isLoading = false;

  /// Constructor
  PaymentController(this.loggedInCustomerId);

  @override
  void onInit() {
    super.onInit();
    print("PaymentController initialized with customerId: $loggedInCustomerId");
    fetchUserBills();
    fetchAllPaymentHistory();
    loadPaymentCount();
  }

  Future<void> loadPaymentCount() async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM ${DBHelper.BILLING} WHERE ${DBHelper.STATUS}= ?',['paid'],);
    payedBill = Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> fetchUserBills() async {
    try {
      isLoading = true;
      update();

      print("Fetching bills for customer ID: $loggedInCustomerId");

      final db = await DBHelper.getInstance.getDB();

      // Query to get bills with payment totals
      final result = await db.rawQuery('''
        SELECT 
          b.${DBHelper.BILL_ID},
          b.${DBHelper.CUSTOMERID},
          b.${DBHelper.UNITCONSUMED},
          b.${DBHelper.TAX},
          b.${DBHelper.CHARGES},
          b.${DBHelper.TOTAL},
          b.${DBHelper.DUEDATE},
          b.${DBHelper.STATUS},
          b.${DBHelper.BILL_AFTER_DUE_DATE},
          COALESCE(p.total_paid, 0) as total_paid
        FROM ${DBHelper.BILLING} b
        LEFT JOIN (
          SELECT ${DBHelper.BILL_ID}, SUM(${DBHelper.AMOUNT_PAID}) as total_paid
          FROM ${DBHelper.PAYMENT_TABLE}
          GROUP BY ${DBHelper.BILL_ID}
        ) p ON b.${DBHelper.BILL_ID} = p.${DBHelper.BILL_ID}
        WHERE b.${DBHelper.CUSTOMERID} = ?
        ORDER BY b.${DBHelper.DUEDATE} DESC
      ''', [loggedInCustomerId]);

      userBills = result;
      print("Fetched ${userBills.length} bills for customer $loggedInCustomerId");

      // Debug: Print first bill if available
      if (userBills.isNotEmpty) {
        print("First bill: ${userBills.first}");
      }

    } catch (e) {
      print("Error fetching user bills: $e");
      userBills = [];
      Get.snackbar("Error", "Failed to fetch bills: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchAllPaymentHistory() async {
    try {
      final db = await DBHelper.getInstance.getDB();

      // Get payment history for this customer's bills
      paymentHistory = await db.rawQuery('''
        SELECT p.*, b.${DBHelper.BILL_ID}
        FROM ${DBHelper.PAYMENT_TABLE} p
        JOIN ${DBHelper.BILLING} b ON p.${DBHelper.BILL_ID} = b.${DBHelper.BILL_ID}
        WHERE b.${DBHelper.CUSTOMERID} = ?
        ORDER BY p.${DBHelper.PAYMENT_DATE} DESC
      ''', [loggedInCustomerId]);

      print("Fetched ${paymentHistory.length} payment records");
      update();
    } catch (e) {
      print("Error fetching payment history: $e");
      paymentHistory = [];
    }
  }

  Future<void> markBillAsPaid(int billId) async {
    try {
      final db = await DBHelper.getInstance.getDB();

      // Get the bill details first
      final billResult = await db.query(
        DBHelper.BILLING,
        where: '${DBHelper.BILL_ID} = ?',
        whereArgs: [billId],
      );

      if (billResult.isEmpty) {
        Get.snackbar("Error", "Bill not found");
        return;
      }

      final bill = billResult.first;
      final dueDate = DateTime.parse(bill[DBHelper.DUEDATE].toString());
      final isOverdue = dueDate.isBefore(DateTime.now());

      // Calculate the amount to pay
      final amountToPay = isOverdue
          ? (bill[DBHelper.BILL_AFTER_DUE_DATE] ?? bill[DBHelper.TOTAL])
          : bill[DBHelper.TOTAL];

      // Record the payment
      await db.insert(DBHelper.PAYMENT_TABLE, {
        DBHelper.BILL_ID: billId,
        DBHelper.AMOUNT_PAID: amountToPay,
        DBHelper.PAYMENT_DATE: DateTime.now().toIso8601String(),
      });

      // Update bill status to paid
      await db.update(
        DBHelper.BILLING,
        {DBHelper.STATUS: 'paid'},
        where: '${DBHelper.BILL_ID} = ?',
        whereArgs: [billId],
      );

      Get.snackbar("Success", "Payment of Rs. ${amountToPay.toString()} recorded successfully!");

      // Refresh data
      await fetchUserBills();
      await fetchAllPaymentHistory();
      await loadPaymentCount();

    } catch (e) {
      print("Error marking bill as paid: $e");
      Get.snackbar("Error", "Failed to process payment: $e");
    }
  }

  Future<void> makePayment(int billId, double amount) async {
    try {
      final db = await DBHelper.getInstance.getDB();

      // Record payment with current timestamp
      await db.insert(DBHelper.PAYMENT_TABLE, {
        DBHelper.BILL_ID: billId,
        DBHelper.AMOUNT_PAID: amount,
        DBHelper.PAYMENT_DATE: DateTime.now().toIso8601String(),
      });

      // Update bill status
      final bill = userBills.firstWhere((b) => b[DBHelper.BILL_ID] == billId);
      final currentPaid = (bill['total_paid'] ?? 0.0).toDouble();
      final totalPaid = currentPaid + amount;

      // Determine which total to use based on due date
      final dueDate = DateTime.parse(bill[DBHelper.DUEDATE].toString());
      final isOverdue = dueDate.isBefore(DateTime.now());
      final totalDue = isOverdue
          ? ((bill[DBHelper.BILL_AFTER_DUE_DATE] ?? bill[DBHelper.TOTAL]) as num).toDouble()
          : (bill[DBHelper.TOTAL] as num).toDouble();

      String status = 'unpaid';
      if (totalPaid >= totalDue) {
        status = 'paid';
      } else if (totalPaid > 0) {
        status = 'partial';
      }

      // Update bill status
      await db.update(
        DBHelper.BILLING,
        {DBHelper.STATUS: status},
        where: '${DBHelper.BILL_ID} = ?',
        whereArgs: [billId],
      );

      // Refresh data
      await fetchUserBills();
      await fetchAllPaymentHistory();

      Get.snackbar("Success", "Payment of Rs. ${amount.toStringAsFixed(2)} processed successfully!");

    } catch (e) {
      print("Error making payment: $e");
      Get.snackbar("Error", "Failed to process payment. Please try again.");
    }
  }

  // Method to refresh all data
  Future<void> refreshData() async {
    await fetchUserBills();
    await fetchAllPaymentHistory();
  }
}