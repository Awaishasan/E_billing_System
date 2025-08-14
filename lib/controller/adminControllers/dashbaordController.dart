import 'package:e_billing_system/contant/Router.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController{
   void goToBillingScreen(){
     Get.toNamed(AppRouter.addbilling);
   }

   void goToCustomer(){
     Get.toNamed(AppRouter.customerPage);
   }

   void goToTarif(){
     Get.toNamed(AppRouter.addtarif);
   }


}