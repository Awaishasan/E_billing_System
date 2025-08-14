import 'package:e_billing_system/components/manageBills.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../controller/adminControllers/billingController.dart';
import '../../../controller/adminControllers/dashbaordController.dart';
import '../../../controller/user_controllers/payment_controller.dart';

class DashbaordAdmin extends StatelessWidget {

  DashbaordAdmin({super.key});



  final billingController = Get.put(BillingController());

  final controller = Get.put(DashboardController());



  @override
  Widget build(BuildContext context) {

    return GetBuilder<DashboardController>(

        builder: (_){
      return Scaffold(
        appBar: AppBar(automaticallyImplyLeading: false,title: Text("Dashboard"),backgroundColor: Colors.grey.shade200,),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

         Padding(
           padding: const EdgeInsets.only(right: 10,left: 10,top: 0),
           child: Container(
             height: 150,
             width: 700,
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(10),
               gradient:LinearGradient(colors: [
                 Colors.blueGrey,
                 Colors.grey
               ]),


               boxShadow: [
                 BoxShadow(
                     spreadRadius: 0.9,
                     blurRadius: 6,
                     color: Colors.blue.shade400
                 )
               ]
             ),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [

               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Container(
                   height: 130,
                   width: 150,
                   decoration: BoxDecoration(
                     boxShadow: [
                       BoxShadow(
                           spreadRadius: 0.9,
                           blurRadius: 6,
                           color: Colors.blue.shade400
                       )
                     ],
                     color: Colors.white,
                     borderRadius: BorderRadius.circular(10)



                   ),
                   child: Center(
                     child: Text(
                       "Bills Generated \n${billingController.billCount}",
                       textAlign: TextAlign.center,
                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                     ),
                   ),
                 ),
               ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Container(
                   height: 130,
                   width: 150,
                   decoration: BoxDecoration(
                     boxShadow: [
                       BoxShadow(
                           spreadRadius: 0.9,
                           blurRadius: 6,
                           color: Colors.blue.shade400
                       )
                     ],
                     color: Colors.white,
                     borderRadius: BorderRadius.circular(10)
                   ),
                   child:  Center(
                     child: Text(
                       "Paid Bills",
                       textAlign: TextAlign.center,
                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                     ),
                   ),
                 ),
               ),
             ],),
           ),
         ),

            //\n${paymentController.loadPaymentCount()}
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Managebills(name: "Tariff", onTab: (){
                  controller.goToTarif();
                }),
                Managebills(name: "Customer", onTab: (){
                  controller.goToCustomer();
                }),
              ],
            )

          ],
        ),
      );
    });

  }
}
