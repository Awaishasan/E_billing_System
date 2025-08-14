import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Managebills extends StatelessWidget {
  final String name;
  final VoidCallback onTab;

  const Managebills({super.key, required this.name, required this.onTab});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTab,
      child: Container(
        height: 100,
        width: 200,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff5F9FAAFF), Color(0x54676F74)],

          ),
          borderRadius: BorderRadius.circular(12),

          boxShadow: [BoxShadow(
            spreadRadius: 0.9,
            blurRadius: 4,
            color: Colors.blue.shade200,
            offset: Offset(2, 2),

          )]
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: CupertinoColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
