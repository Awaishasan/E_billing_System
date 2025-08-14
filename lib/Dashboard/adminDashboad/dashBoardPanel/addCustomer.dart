// lib/screens/customer_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/adminControllers/customerController.dart';


class CustomerPage extends StatelessWidget {
  final controller = Get.put(CustomerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: const Text("Customers"),
        actions: [


        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child:   Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              width: 400,
              child: TextField(
                onChanged: (value) => controller.searchCustomer(value),
                decoration: InputDecoration(
                  hintText: "Search customer by name",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.all(10),
                ),
              ),
            ),
          ),
        ),
        ),
      body: GetBuilder<CustomerController>(builder: (_) {
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            children: [
              // Table View
              Expanded(
                flex: 3,
                child: controller.filteredCustomers.isEmpty
                    ? Center(child: Text("No Customers Yet"))
                    : SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("ID")),
                      DataColumn(label: Text("Name")),
                      DataColumn(label: Text("Phone")),
                      DataColumn(label: Text("Email")),
                      DataColumn(label: Text("Address")),
                    ],
                    rows: controller.filteredCustomers.map((customer) {
                      return DataRow(cells: [
                        DataCell(Text(customer['Id'].toString())),
                        DataCell(Text(customer['name'])),
                        DataCell(Text(customer['phone'])),
                        DataCell(Text(customer['email'])),
                        DataCell(Text(customer['address'])),
                      ]);
                    }).toList(),
                  ),
                ),
              ),

              // ListTile View (Right side)
              Expanded(
                flex: 2,
                child: ListView.builder(
                  itemCount: controller.filteredCustomers.length,
                  itemBuilder: (context, index) {
                    final customer = controller.filteredCustomers[index];
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(
                          color: Colors.black,
                          blurRadius: 1
                        )],
                      ),
                      child: ListTile(
                        leading: Icon(Icons.person),
                        title: Text(customer['name']),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _confirmDelete(context, controller, customer['Id']);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCustomerDialog(context, controller),
        child: Icon(Icons.add),
      ),
    );
  }


  void _confirmDelete(BuildContext context, CustomerController controller, int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this customer?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteCustomer(id);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }


  void _showAddCustomerDialog(BuildContext context, CustomerController controller) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Customer"),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                  validator: (value) => value!.isEmpty ? "Enter name" : null,
                ),
                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: "Phone"),
                  validator: (value) => value!.isEmpty && value!.length != 11 ? "Enter valid phone" : null,
                ),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                  validator: (value) => value!.isEmpty ? "Enter email" : null,
                ),
                TextFormField(
                  controller: addressController,
                  decoration: const InputDecoration(labelText: "Address"),
                  validator: (value) => value!.isEmpty ? "Enter address" : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                controller.addCustomer(
                  nameController.text,
                  phoneController.text,
                  emailController.text,
                  addressController.text,
                );
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
