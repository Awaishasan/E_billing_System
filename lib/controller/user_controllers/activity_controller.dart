import 'package:e_billing_system/models/activity_model.dart';
import 'package:get/get.dart';

import '../../components/images.dart';

class ActivityController extends GetxController{
  final ActivityData = [
    ActivityModel(image: "asset/images/credit-card.png", value: "20", title: "credit"),
    ActivityModel(image: "asset/images/lightning.png", value: "80", title: "Bills")

  ];
}