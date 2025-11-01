import 'package:flutter/material.dart';

class buttonModel extends StatelessWidget {
  buttonModel({this.text,this.ontap});
  Function()? ontap;
  String? text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:ontap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text!,
            style: TextStyle(color: Color(0xff16476A), fontSize: 24),
          ),
        ),
      ),
    );
  }
}
