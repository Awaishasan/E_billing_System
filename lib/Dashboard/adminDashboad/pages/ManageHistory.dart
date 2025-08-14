import 'package:flutter/material.dart';

class Managehistory extends StatelessWidget {
  const Managehistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("History",style: TextStyle(color: Colors.black),),
        automaticallyImplyLeading: false,),
    );
  }
}
