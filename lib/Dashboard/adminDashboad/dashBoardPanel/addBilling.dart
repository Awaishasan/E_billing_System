import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controller/adminControllers/billingController.dart';
import '../../../controller/adminControllers/customerController.dart';

class BillScreen extends StatelessWidget {
  final billingController = Get.put(BillingController());
  final customerController = Get.put(CustomerController());

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BillingController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text("Generate Bill"),backgroundColor: Colors.grey.shade200,),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Dropdown: Select Customer
                        SizedBox(
                          height: 50,
                          width: 400,
                          child: DropdownButtonFormField<int>(
                            value:
                                billingController.selectedCustomerId == 0
                                    ? null
                                    : billingController.selectedCustomerId,
                            hint: const Text("Select Customer"),
                            items:
                                customerController.customers.map((customer) {
                                  return DropdownMenuItem<int>(
                                    value: customer['Id'],
                                    child: Text(
                                      "${customer['name']} (${customer['phone']})",
                                    ),
                                  );
                                }).toList(),
                            onChanged: (value) {
                              billingController.selectedCustomerId = value!;
                              billingController.update();
                            },
                          ),
                        ),
                        const SizedBox(height: 16),

                        /// Units Consumed Field
                        _buildNumberField(
                          "Units Consumed",
                          billingController.unitController,
                          (value) {
                            billingController.unitsConsumed =
                                int.tryParse(value) ?? 0;
                            billingController.calculateTotal(
                              billingController.unitsConsumed,
                              billingController.tax,
                              billingController.charges,
                            );
                          },
                        ),
                        const SizedBox(height: 10),

                        /// Tax Field
                        _buildNumberField(
                          "Tax",
                          billingController.taxController,
                          (value) {
                            billingController.tax =
                                double.tryParse(value) ?? 0.0;
                            billingController.calculateTotal(
                              billingController.unitsConsumed,
                              billingController.tax,
                              billingController.charges,
                            );
                          },
                        ),
                        const SizedBox(height: 10),

                        /// Charges Field
                        _buildNumberField(
                          "Other Charges",
                          billingController.chargesController,
                          (value) {
                            billingController.charges =
                                double.tryParse(value) ?? 0.0;
                            billingController.calculateTotal(
                              billingController.unitsConsumed,
                              billingController.tax,
                              billingController.charges,
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        /// Total Display
                        Text(
                          "Total: Rs. ${billingController.total.toStringAsFixed(2)}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 16),

                        /// Due Date Picker
                        Row(
                          children: [
                            Text(
                              "Due Date: ${DateFormat('yyyy-MM-dd').format(billingController.dueDate)}",
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.blueGrey
                              ),
                              onPressed: () async {
                                DateTime? picked = await showDatePicker(
                                  context: context,
                                  initialDate: billingController.dueDate,
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime(2100),
                                );
                                if (picked != null) {
                                  billingController.dueDate = picked;
                                  billingController.update();
                                }
                              },
                              child: const Text("Select Due Date"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        /// Submit Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.blueGrey
                          ),
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              if (billingController.selectedCustomerId == 0) {
                                Get.snackbar(
                                  "Error",
                                  "Please select a customer",
                                );
                                return;
                              }

                              // Ensure fields are up-to-date
                              billingController.unitsConsumed =
                                  int.tryParse(
                                    billingController.unitController.text,
                                  ) ??
                                  0;
                              billingController.tax =
                                  double.tryParse(
                                    billingController.taxController.text,
                                  ) ??
                                  0.0;
                              billingController.charges =
                                  double.tryParse(
                                    billingController.chargesController.text,
                                  ) ??
                                  0.0;
                              billingController.calculateTotal(
                                billingController.unitsConsumed,
                                billingController.tax,
                                billingController.charges,
                              );

                              await billingController.generateBill();
                              billingController.resetFields();
                            }
                          },
                          child: const Text("Generate Bill"),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                /// Bills Table
                Expanded(
                  flex: 3,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text("CustomerID")),
                        DataColumn(label: Text("UnitConsumed")),
                        DataColumn(label: Text("Tax")),
                        DataColumn(label: Text("Charges")),
                        DataColumn(label: Text("Total")),
                        DataColumn(label: Text("DueDate")),
                        DataColumn(label: Text("Status")),
                        DataColumn(label: Text("After Due")),
                        DataColumn(label: Text("Action"))
                      ],
                      rows:
                          billingController.bills.map((bill) {
                            return DataRow(
                              cells: [
                                DataCell(Text(bill['customerId'].toString())),
                                DataCell(
                                  Text(bill['unit_consumed'].toString()),
                                  showEditIcon: true,
                                  onTap: () {
                                    billingController.unitConsumedEditDialogBox(
                                      bill,
                                    );
                                  },
                                ),
                                DataCell(Text(bill['tax'].toString())),
                                DataCell(Text(bill['charges'].toString())),
                                DataCell(Text(bill['total'].toString())),
                                DataCell(Text(bill['dueDate'].toString())),
                                DataCell(
                                  Text(bill['status'].toString()),
                                  showEditIcon: true,
                                  onTap: () {
                                    billingController.statusEditDialogBox(bill);
                                  },
                                ),
                                DataCell(
                                  Text(bill['bill_after_due_date'].toString()),
                                ),
                                DataCell(
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () async {
                                      await  billingController.deleteBill(bill["id"]);
                                      billingController.loadBills();
                                       // Pass the tariff id
                                      // Refresh the table after deletion
                                      Get.snackbar(
                                        "Deleted",
                                        "Bill deleted successfully",
                                      );
                                    },
                                  ),
                                ),
                                
                              ],
                            );
                          }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNumberField(
    String label,
    TextEditingController controller,
    Function(String) onChanged,
  ) {
    return SizedBox(
      height: 50,
      width: 400,
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return "$label is required";
          }
          if (double.tryParse(value) == null) {
            return "Enter a valid number";
          }
          return null;
        },
      ),
    );
  }
}
