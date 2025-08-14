import 'package:get/get.dart';

import '../../dataLocal/db_connection.dart';

class CustomerController extends GetxController {
  List<Map<String, dynamic>> customers = [];
  List<Map<String, dynamic>> filteredCustomers = [];



  @override
  void onInit() {
    super.onInit();
    fetchCustomers();
  }

  Future<void> fetchCustomers() async {
    customers = await DBHelper.getInstance.getCustomers();
    update(); // refresh UI
  }

  Future<int?> getCustomerIdByEmail(String email) async {
    final db = await DBHelper.getInstance.getDB();
    final result = await db.query(
      DBHelper.CUSTOMER,
      where: '${DBHelper.CUSTOMER_EMAIL} = ?',
      whereArgs: [email],
    );

    if (result.isNotEmpty) {
      return result.first[DBHelper.CUSTOMER_ID] as int;
    } else {
      return null;
    }
  }


  Future<void> addCustomer(String name, String phone, String email, String address) async {
    await DBHelper.getInstance.insertCustomer({
      DBHelper.CUSTOMER_NAME: name,
      DBHelper.CUSTOMER_PHONE: phone,
      DBHelper.CUSTOMER_EMAIL: email,
      DBHelper.CUSTOMER_ADDRESS: address,
    });

    print("Customer inserted: $name");
    fetchCustomers(); // refresh list after insert
  }

  Future<void> deleteCustomer(int id) async {
    var db = await DBHelper.getInstance.getDB();
    await db.delete(DBHelper.CUSTOMER, where: 'Id = ?', whereArgs: [id]);
    fetchCustomers();
  }

  void searchCustomer(String query) {
    if (query.isEmpty) {
      filteredCustomers = List.from(customers);
    } else {
      filteredCustomers = customers.where((customer) {
        return customer['name'].toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    update();
  }



}

