import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/adminControllers/billingController.dart';
import '../../controller/adminControllers/customerController.dart';
import '../../controller/user_controllers/payment_controller.dart';
import '../../dataLocal/db_connection.dart';

class PaymentScreen extends StatelessWidget {


  final int customerId;

  PaymentScreen({Key? key, required this.customerId}) : super(key: key);

  final billingController = Get.put(BillingController());
  final customerController = Get.put(CustomerController());

  // factory PaymentScreen.fromRoute() {
  //   final args = Get.arguments;
  //   if (args == null || args['customerId'] == null) {
  //     Get.snackbar("Error", "Missing customer ID");
  //     Future.delayed(Duration(seconds: 1), () => Get.back());
  //     return  PaymentScreen(customerId: 0);
  //   }
  //
  //   return PaymentScreen(customerId: args['customerId']);
  // }

  @override
  Widget build(BuildContext context) {

    if (customerController.customers.isEmpty) {
      customerController.fetchCustomers();
    }

    return GetBuilder<BillingController>(
      builder: (_) {
        return Scaffold(

          appBar: AppBar(title: Text("User Bills"),backgroundColor: Color(0xffc3ceda),),
          body: ListView.builder(
            itemCount: billingController.bills.length,
            itemBuilder: (context, index) {
              final bill = billingController.bills[index];
              final isUnpaid = bill['status'].toString().toLowerCase() == 'unpaid';


              // customer details
              final customer = customerController.customers.firstWhere(
                    (c) => c['Id'] == bill['customerId'],
                orElse: () => {'name': 'Unknown', 'phone': ''},
              );

              return Card(
                color: Colors.blueGrey,
                margin: EdgeInsets.all(8),
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bill header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Bill #${bill['id']}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4,),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(" ${customer['name']} [customerID: ${bill['customerId']}]",style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                            ),),
                          ),
                          Text(
                            "Due: ${bill['dueDate']}",
                            style: TextStyle(
                              color: isUnpaid && DateTime.parse(bill['dueDate']).isBefore(DateTime.now())
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),

                      // Bill details
                      Table(
                        columnWidths: {
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(3),
                        },
                        children: [
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Customer ID:"),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(bill['customerId'].toString()),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Units Consumed:"),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(bill['unit_consumed'].toString()),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Tax:"),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(bill['tax'].toString()),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Charges:"),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(bill['charges'].toString()),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(
                                  "Total:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(
                                  "Rs. ${bill['total'].toString()}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text("Status:"),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 8),
                                child: Text(
                                  bill['status'].toString(),
                                  style: TextStyle(
                                    color: isUnpaid ? Colors.red : Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Pay button (only for unpaid bills)
                      if (isUnpaid)
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () async {
                              // Show confirmation dialog
                              bool confirm = await Get.defaultDialog(
                                title: "Confirm Payment",
                                middleText: "Are you sure you want to pay this bill?",
                                textConfirm: "Pay",
                                textCancel: "Cancel",
                                confirmTextColor: Colors.white,
                                buttonColor: Colors.green,
                                onConfirm: () async {
                                  // Update bill status to paid
                                  final db = await DBHelper.getInstance.getDB();
                                  await db.update(
                                    DBHelper.BILLING,
                                    {DBHelper.STATUS: "paid"},
                                    where: "${DBHelper.BILL_ID} = ?",
                                    whereArgs: [bill['id']],
                                  );
                                  Get.back();
                                  billingController.loadBills(); // Refresh the list
                                  Get.snackbar(
                                    "Success",
                                    "Payment completed successfully",
                                    colorText: Colors.white,
                                    backgroundColor: Colors.green,
                                  );
                                },
                              );
                            },
                            child: Text("Pay Now"),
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
    );


      /*Scaffold(
      appBar: AppBar(
        title: const Text("My Bills & Payments"),
        backgroundColor: Colors.blueGrey[700],
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => controller.refreshData(),
          ),
        ],
      ),
      body: GetBuilder<PaymentController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              // Bill Summary
              Expanded(flex: 2, child: _buildBillsList(controller)),

              // Payment History
              Expanded(flex: 1, child: _buildPaymentHistory(controller)),
            ],
          );
        },
      ),
    );*/
  }

  Widget _buildBillsList(PaymentController controller) {
    if (controller.userBills.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              "No bills found",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              "Your bills will appear here once generated",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.refreshData(),
      child: ListView.builder(
        itemCount: controller.userBills.length,
        itemBuilder: (context, index) {
          final bill = controller.userBills[index];

          // Safely parse the due date
          DateTime dueDate;
          try {
            dueDate = DateTime.parse(bill[DBHelper.DUEDATE].toString());
          } catch (e) {
            dueDate = DateTime.now();
          }

          final isOverdue = dueDate.isBefore(DateTime.now());
          final baseAmount = (bill[DBHelper.TOTAL] ?? 0).toDouble();
          final overdueAmount =
              (bill[DBHelper.BILL_AFTER_DUE_DATE] ?? baseAmount).toDouble();
          final amountDue = isOverdue ? overdueAmount : baseAmount;
          final amountPaid = (bill['total_paid'] ?? 0).toDouble();
          final balance = amountDue - amountPaid;

          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 3,
            child: ExpansionTile(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Bill #${bill[DBHelper.BILL_ID]}"),
                  Chip(
                    label: Text(
                      (bill[DBHelper.STATUS] ?? 'Unknown')
                          .toString()
                          .toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(
                          bill[DBHelper.STATUS]?.toString(),
                        ),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: _getStatusColor(
                      bill[DBHelper.STATUS]?.toString(),
                    ).withOpacity(0.1),
                  ),
                ],
              ),
              subtitle: Text(
                "Due: ${DateFormat('dd MMM yyyy').format(dueDate)}",
                style: TextStyle(
                  color: isOverdue ? Colors.red : Colors.grey,
                  fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBillRow(
                        "Units Consumed",
                        "${bill[DBHelper.UNITCONSUMED] ?? 0}",
                      ),
                      _buildBillRow(
                        "Tax",
                        "Rs. ${((bill[DBHelper.TAX] ?? 0).toDouble()).toStringAsFixed(2)}",
                      ),
                      _buildBillRow(
                        "Charges",
                        "Rs. ${((bill[DBHelper.CHARGES] ?? 0).toDouble()).toStringAsFixed(2)}",
                      ),
                      _buildBillRow(
                        "Subtotal",
                        "Rs. ${baseAmount.toStringAsFixed(2)}",
                      ),

                      if (isOverdue && overdueAmount > baseAmount)
                        _buildBillRow(
                          "Late Fee",
                          "Rs. ${(overdueAmount - baseAmount).toStringAsFixed(2)}",
                          isHighlight: true,
                        ),

                      _buildBillRow(
                        "Amount Due",
                        "Rs. ${amountDue.toStringAsFixed(2)}",
                        isBold: true,
                      ),
                      _buildBillRow(
                        "Amount Paid",
                        "Rs. ${amountPaid.toStringAsFixed(2)}",
                      ),
                      _buildBillRow(
                        "Balance",
                        "Rs. ${balance.toStringAsFixed(2)}",
                        isBold: true,
                        isHighlight: balance > 0,
                      ),

                      const SizedBox(height: 16),

                      if (balance > 0)
                        ElevatedButton(
                          onPressed:
                              () => _showPaymentDialog(
                                context,
                                bill,
                                balance,
                                controller,
                              ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueGrey[700],
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 50),
                          ),
                          child: Text("Pay Rs. ${balance.toStringAsFixed(2)}"),
                        )
                      else
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, color: Colors.green),
                              SizedBox(width: 8),
                              Text(
                                "Fully Paid",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      case 'unpaid':
      default:
        return Colors.red;
    }
  }

  Widget _buildBillRow(
    String label,
    String value, {
    bool isBold = false,
    bool isHighlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
              color: isHighlight ? Colors.red : Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color:
                  isBold
                      ? Colors.blueGrey
                      : isHighlight
                      ? Colors.red
                      : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentHistory(PaymentController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Recent Payment History",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child:
              controller.paymentHistory.isEmpty
                  ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history, size: 48, color: Colors.grey),
                        SizedBox(height: 8),
                        Text(
                          "No payment history",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                  : ListView.builder(
                    itemCount: controller.paymentHistory.length,
                    itemBuilder: (context, index) {
                      final payment = controller.paymentHistory[index];

                      DateTime paymentDate;
                      try {
                        paymentDate = DateTime.parse(
                          payment[DBHelper.PAYMENT_DATE].toString(),
                        );
                      } catch (e) {
                        paymentDate = DateTime.now();
                      }

                      return ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Colors.green,
                          child: Icon(Icons.payment, color: Colors.white),
                        ),
                        title: Text(
                          "Rs. ${((payment[DBHelper.AMOUNT_PAID] ?? 0).toDouble()).toStringAsFixed(2)}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "Bill #${payment[DBHelper.BILL_ID]} • ${DateFormat('dd MMM yyyy – hh:mm a').format(paymentDate)}",
                        ),
                        trailing: const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }

  void _showPaymentDialog(
    BuildContext context,
    Map<String, dynamic> bill,
    double balance,
    PaymentController controller,
  ) {
    final amountController = TextEditingController(
      text: balance.toStringAsFixed(2),
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Make Payment"),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Bill #${bill[DBHelper.BILL_ID]}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Balance Due: Rs. ${balance.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Payment Amount",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.currency_rupee),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Enter amount";
                    final amount = double.tryParse(value);
                    if (amount == null) return "Invalid amount";
                    if (amount > balance) return "Amount exceeds balance";
                    if (amount <= 0) return "Amount must be positive";
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final amount = double.parse(amountController.text);
                  controller.makePayment(bill[DBHelper.BILL_ID], amount);
                  Get.back();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey[700],
                foregroundColor: Colors.white,
              ),
              child: const Text("Confirm Payment"),
            ),
          ],
        );
      },
    );
  }
}
