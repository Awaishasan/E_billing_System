import 'package:flutter/cupertino.dart';

import 'activity_detail_card.dart';
import 'header_widget.dart';
import 'line_chart_card.dart';

class DashboardWidget extends StatelessWidget {
  const DashboardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        SizedBox(height: 10,),
           HeaderWidget(),

         SizedBox(height: 18,),

         ActivityDetailCard(),
          SizedBox(height: 18,),
          LineChartCard()

      ],),
    );
  }
}
