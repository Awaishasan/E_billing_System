import 'package:e_billing_system/contant/verticalNavigaterBar.dart';
import 'package:get/get.dart';

import '../Dashboard/adminDashboad/dashBoardPanel/addBilling.dart';
import '../Dashboard/adminDashboad/dashBoardPanel/addCustomer.dart';
import '../Dashboard/adminDashboad/dashBoardPanel/addTarif.dart';
import '../Dashboard/adminDashboad/pages/Dashbaord.dart';
import '../Dashboard/userDashboard/history_screen.dart';
import '../Dashboard/userDashboard/payment_screen.dart';
import '../Dashboard/userDashboard/profile_screen.dart';
import '../Dashboard/userDashboard/userHomeScreen.dart';
import '../userAuthentication/signin_Screen.dart';
import '../userAuthentication/signup_screen.dart';

class AppRouter{
  static const signupScreen = "/signupScreen";
  static const signinScreen = "/signinScreen";
  static const userDashboard = "/userDashboard";
  static const adminDashboard = "/adminDashboard";
  static const dashbaordAdmin = "/dashbaordAdmin";
  static const addbilling = "/addbilling";
  static const customerPage = "/customerPage";
  static const addtarif = "/addtarif";
  static const historyScreen = "/historyScreen";
  static const paymentScreen = "/paymentScreen";
  static const profileScreen = "/profileScreen";

  static final route = [
   GetPage(name: signupScreen, page: ()=>SignupScreen()),
   GetPage(name: signinScreen, page: ()=>SigninScreen()),
   GetPage(name: adminDashboard, page: ()=>NavigaterBar()),
   GetPage(name: userDashboard, page: ()=>UserDashboard()),
   GetPage(name: dashbaordAdmin, page: ()=>DashbaordAdmin()),
   GetPage(name: customerPage, page: ()=>CustomerPage()),
   GetPage(name: addtarif, page: ()=>TariffScreen()),
   GetPage(name: profileScreen, page: ()=>ProfileScreen()),
   GetPage(name: paymentScreen, page: ()=>PaymentScreen(customerId: int.fromEnvironment(paymentScreen))),
   GetPage(name: historyScreen, page: ()=>HistoryScreen()),
  ];
}