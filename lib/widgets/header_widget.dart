import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.black,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0)
          ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
          contentPadding: EdgeInsets.symmetric(vertical: 4),
        hintText: "Search",
        prefixIcon: Icon(Icons.search,color: Colors.grey,size: 21,)

      ),
    );
  }
}
