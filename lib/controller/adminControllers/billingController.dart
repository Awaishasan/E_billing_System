import 'package:e_billing_system/controller/adminControllers/customerController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

import '../../dataLocal/db_connection.dart';

class BillingController extends GetxController {
  final unitController = TextEditingController();
  final taxController = TextEditingController();
  final chargesController = TextEditingController();
  final totalController = TextEditingController();

  List<Map<String, dynamic>> bills = [];
  List<Map<String, dynamic>> allBills = [];
  List<Map<String, dynamic>> tariffList = [];
  int billCount = 0;

  // load  the traiff
  Future<void> loadTariffs() async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.query('tariffs', orderBy: 'starting_date DESC');
    tariffList = result;
    update();
  }

  /// inserting a tariff

  Future<void> insertTariff(
    double rate1,
    double rate2,
    double rate3,
    DateTime startDate,
  ) async {
    final db = await DBHelper.getInstance.getDB();
    await db.insert('tariffs', {
      'Rate1': rate1,
      'RATE2': rate2,
      'RATE3': rate3,
      'starting_date': startDate.toIso8601String(),
    });
    print("Tariff saved successfully.");
    await loadTariffs();
  }

  // delete tariff
  Future<void> deleteTariff(int id) async {
    final db = await DBHelper.getInstance.getDB();
    await db.delete('tariffs', where: 'TARIFF_ID = ?', whereArgs: [id]);
    await loadTariffs();
    update();
  }



  /// get latest tariff

  int selectedCustomerId = 0;
  int unitsConsumed = 0;
  double tax = 0.0;
  double charges = 0.0;
  double total = 0.0;

  DateTime dueDate = DateTime.now();

  @override
  void onInit() {
    super.onInit();

    loadBills();
    loadBillCount();

    loadTariffs();
  }

  Future<Map<String, dynamic>> getLatestTariff() async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.query(
      'tariffs',
      orderBy: 'starting_date DESC',
      limit: 1,
    );
    print("Tariff Query Result: $result");
    if (result.isNotEmpty) {
      return result.first;
    } else {
      return {};
    }
  }

  Future<void> calculateTotal(
    int unitConsumed,
    double tax,
    double charges,
  ) async {
    try {
      final tariff = await getLatestTariff();
      double rate;
      if (unitConsumed < 100) {
        rate = tariff['RATE1'];
      } else if (unitConsumed >= 100 && unitConsumed < 200) {
        rate = tariff['RATE2'];
      } else {
        rate = tariff['RATE3'];
      }

      total = (unitConsumed * rate) + tax + charges;
      totalController.text = total.toStringAsFixed(2);
    } catch (e) {
      Get.snackbar(
        "Tariff Error",
        "Please add tariff data before calculating bills.",
      );
    }
    update();
  }
  Future<void> loadBillCount() async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM ${DBHelper.BILLING}');
    billCount = Sqflite.firstIntValue(result) ?? 0;
  }
  Future<void> loadBills() async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.query(DBHelper.BILLING);
    allBills = result;
    bills = result;
    update();
  }

  Future<void> deleteBill(int id) async {
    final db = await DBHelper.getInstance.getDB();
    await db.delete("BILLING", where: "id = ?", whereArgs: [id]);
    await loadBills();
    update();
  }

  Future<void> generateBill() async {
    final db = await DBHelper.getInstance.getDB();

    double billAfterDueDate = total;
    if (dueDate.isBefore(DateTime.now())) {
      billAfterDueDate += 1500;
    }

    await db.insert(DBHelper.BILLING, {
      DBHelper.CUSTOMERID: selectedCustomerId,
      DBHelper.UNITCONSUMED: unitsConsumed,
      DBHelper.TAX: tax,
      DBHelper.CHARGES: charges,
      DBHelper.TOTAL: total,
      DBHelper.DUEDATE: DateFormat('yyyy-MM-dd').format(dueDate),
      DBHelper.STATUS: "unpaid",
      DBHelper.BILL_AFTER_DUE_DATE: billAfterDueDate,
    });
    await loadBillCount();

    // Fetch customer email
    // final customerController = Get.find<CustomerController>();
    // final customer = customerController.customers.firstWhere(
    //       (c) => c['Id'] == selectedCustomerId,
    // );
    //
    // if (customer != null && customer['email'] != null) {
    //   final customerEmail = customer['email'];
    //
    //   // Use DBHelper constants for column names
    //   await db.insert(DBHelper.NOTIFICATION, {
    //     DBHelper.CUSTOMEREMAIL: customerEmail,
    //     DBHelper.MESSAGE: "A new bill has been generated. Please review and pay before due date.",
    //     DBHelper.CREATED_AT: DateTime.now().toIso8601String(),
    //   });
    // }

    Get.snackbar("Success", "Bill generated successfully!");
    await loadBills();
    update();
  }

  void resetFields() {
    selectedCustomerId = 0;
    unitsConsumed = 0;
    tax = 0.0;
    charges = 0.0;
    total = 0.0;
    dueDate = DateTime.now();

    unitController.clear();
    taxController.clear();
    chargesController.clear();
    totalController.clear();

    update();
  }

  void unitConsumedEditDialogBox(Map<String, dynamic> bill) {
    final unitController = TextEditingController(
      text: bill['unit_consumed'].toString(),
    );

    Get.defaultDialog(
      title: "Edit bill",
      content: TextFormField(
        controller: unitController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: "unit Consumed"),
      ),
      textConfirm: "update",
      textCancel: "cancel",

      onConfirm: () async {
        int updateUnit =
            int.tryParse(unitController.text) ?? bill['unit_consumed'];

        final db = await DBHelper.getInstance.getDB();
        await db.update(
          DBHelper.BILLING,
          {DBHelper.UNITCONSUMED: updateUnit},
          where: "${DBHelper.BILL_ID}= ?",
          whereArgs: [bill['id']],
        );
        Get.back();
        await loadBills();
      },
    );
  }

  void statusEditDialogBox(Map<String, dynamic> bill) {
    // Ensure the initial value matches exactly one of the dropdown items
    String selectedStatus = bill['status']?.toString() ?? 'Unpaid';
    // Normalize the value to match exactly your dropdown items
    selectedStatus =
        ['Paid', 'Unpaid'].contains(selectedStatus) ? selectedStatus : 'Unpaid';

    Get.defaultDialog(
      title: "Edit Status",
      content: StatefulBuilder(
        builder: (context, setState) {
          return DropdownButton<String>(
            value: selectedStatus,
            items:
                ['Paid', 'Unpaid'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
            onChanged: (newValue) {
              if (newValue != null) {
                setState(() {
                  selectedStatus = newValue;
                });
              }
            },
          );
        },
      ),
      textConfirm: "Update",
      textCancel: "Cancel",
      onConfirm: () async {
        final db = await DBHelper.getInstance.getDB();
        await db.update(
          DBHelper.BILLING,
          {DBHelper.STATUS: selectedStatus},
          where: "${DBHelper.BILL_ID} = ?",
          whereArgs: [bill['id']],
        );
        Get.back();
        await loadBills(); // reload table
        update(); // required for GetBuilder
      },
    );
  }
}
