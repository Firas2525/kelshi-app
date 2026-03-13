import 'package:flutter/material.dart';

class DeliveryTextField extends StatelessWidget {
  const DeliveryTextField(
      {super.key,
      required this.hintText,
      required this.length,
      required this.controller});

  final String hintText;
  final TextEditingController controller;
  final int length;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: length,
      controller: controller,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xff838383)),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xffE6E6E6), width: 1),
            borderRadius: BorderRadius.circular(7)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xffE6E6E6), width: 1),
            borderRadius: BorderRadius.circular(7)),
      ),
    );
  }
}
