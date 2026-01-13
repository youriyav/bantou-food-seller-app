import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key,
     required this.placeholder,
     required  this.controller,
     this.isPassword=false,
     this.isEnable=true,
   });
  String placeholder;
  bool isPassword;
  bool isEnable;
  TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: isEnable,
      controller: controller,
      obscureText: this.isPassword,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        hintText: placeholder,
      ),
    );
  }
}
