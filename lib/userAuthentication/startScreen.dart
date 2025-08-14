import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Startscreen extends StatelessWidget {
  const Startscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Container(

          height:double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black87,


          ),
        ),
        Center(
          child: Container(
            height: 400,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: Offset(0, 4)
                  )
                ]
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
              child: Column(children: [
                Text("E Billing System",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Text("----------------"),
                SizedBox(height: Get.height *.1,),
               GestureDetector(
                 onTap: (){},
                 child: Container(
                   height: 50,
                   width: double.infinity,
                   decoration: BoxDecoration(
                     gradient: LinearGradient(colors: [Colors.blueGrey,Colors.black12]),
                     borderRadius: BorderRadius.circular(10),
                     boxShadow: [
                       BoxShadow(
                         color: Colors.grey.withOpacity(0.5),
                         spreadRadius: 2,
                         blurRadius: 10,
                         offset: Offset(0, 4)
                       )
                     ],
                   ),
                   child: Center(child: Text("sign in",style: TextStyle(fontSize: 20,color: Colors.white),)),
                 ),
               ),
                SizedBox(height: Get.height *.01,),

               Text("OR",style: TextStyle(fontSize: 10,fontWeight: FontWeight.w700),),
               GestureDetector(
                 onTap: (){},
                 child: Container(
                   height: 50,
                   width: double.infinity,
                   decoration: BoxDecoration(
                     gradient: LinearGradient(colors: [Colors.blueGrey,Colors.black12]),
                     borderRadius: BorderRadius.circular(10),
                     boxShadow: [
                       BoxShadow(
                         color: Colors.grey.withOpacity(0.5),
                         spreadRadius: 2,
                         blurRadius: 10,
                         offset: Offset(0, 4)
                       )
                     ],
                   ),
                   child: Center(child: Text("sign up",style: TextStyle(fontSize: 20,color: Colors.white),)),
                 ),
               ),
              ],),
            ),
          ),

        )


      ],),
    );
  }
}
