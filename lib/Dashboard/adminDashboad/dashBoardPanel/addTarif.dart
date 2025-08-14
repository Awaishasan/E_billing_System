import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controller/adminControllers/billingController.dart';

class TariffScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final rate1Controller = TextEditingController();
  final rate2Controller = TextEditingController();
  final rate3Controller = TextEditingController();

  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final controller = Get.put(BillingController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BillingController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(
            title: Text("Tariff Settings"),backgroundColor: Colors.grey.shade200,
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(50),
              child: Text(
                "Tariff History",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Form(
                      key: _formKey,
                      child: Container(
                        height: 300,
                        width: 450,
                        padding: EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black45,
                              blurRadius: 1,
                              offset: Offset(2, 2),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildNumberField("Rate 1", rate1Controller),
                            _buildNumberField("Rate 2", rate2Controller),
                            _buildNumberField("Rate 3", rate3Controller),
                            SizedBox(height: 10),
                            Obx(
                              () => Row(
                                children: [
                                  Text(
                                    selectedDate.value == null
                                        ? 'Pick Starting Date'
                                        : 'Date: ${DateFormat('yyyy-MM-dd').format(selectedDate.value!)}',
                                  ),
                                  SizedBox(width: 10),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blueGrey,
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () async {
                                      final picked = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100),
                                      );
                                      if (picked != null) {
                                        selectedDate.value = picked;
                                      }
                                    },
                                    child: Text("Pick Date"),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueGrey,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () async {
                                if (_formKey.currentState!.validate() &&
                                    selectedDate.value != null) {
                                  await controller.insertTariff(
                                    double.parse(rate1Controller.text),
                                    double.parse(rate2Controller.text),
                                    double.parse(rate3Controller.text),
                                    selectedDate.value!,
                                  );
                                  rate1Controller.clear();
                                  rate2Controller.clear();
                                  rate3Controller.clear();
                                  selectedDate.value = null;
                                  Get.snackbar(
                                    "Success",
                                    "Tariff Saved Successfully",
                                  );
                                } else {
                                  Get.snackbar(
                                    "Error",
                                    "Please fill all fields and select a date",
                                  );
                                }
                              },
                              child: Text("Save Tariff"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 90),

                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),

                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text("Rate 1")),
                            DataColumn(label: Text("Rate 2")),
                            DataColumn(label: Text("Rate 3")),
                            DataColumn(label: Text("Start Date")),
                            DataColumn(label: Text("Actions")),
                          ],
                          rows:
                              controller.tariffList.map((tariff) {
                                return DataRow(
                                  cells: [
                                    DataCell(Text(tariff['RATE1'].toString())),
                                    DataCell(Text(tariff['RATE2'].toString())),
                                    DataCell(Text(tariff['RATE3'].toString())),
                                    DataCell(
                                      Text(
                                        tariff['starting_date']
                                            .toString()
                                            .split('T')
                                            .first,
                                      ),
                                    ),
                                    DataCell(
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () async {
                                          await controller.deleteTariff(
                                            tariff['TARIFF_ID'],
                                          ); // Pass the tariff id
                                          controller
                                              .loadTariffs(); // Refresh the table after deletion
                                          Get.snackbar(
                                            "Deleted",
                                            "Tariff entry deleted successfully",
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
            ),
          ),
        );
      },
    );
  }

  Widget _buildNumberField(String label, TextEditingController controller) {
    return Container(
      width: 400,
      margin: EdgeInsets.symmetric(horizontal: 9, vertical: 9),

      child: TextFormField(
        controller: controller,

        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
        ),
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Enter $label';
          if (double.tryParse(value) == null) return 'Enter a valid number';
          return null;
        },
      ),
    );
  }
}
