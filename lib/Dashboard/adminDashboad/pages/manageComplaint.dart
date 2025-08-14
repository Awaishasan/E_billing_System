import 'package:flutter/material.dart';

class Managecomplaint extends StatelessWidget {
  const Managecomplaint({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Complaint",style: TextStyle(color:Colors.black ),
      ),
        automaticallyImplyLeading: false,
      ),
    );
  }
}
