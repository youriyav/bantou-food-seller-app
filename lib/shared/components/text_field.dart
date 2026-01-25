import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key,
     required this.placeholder,
     required  this.controller,
     this.isPassword=false,
     this.isEnable=true,
     this.suffixIcon,
   });
  String placeholder;
  bool isPassword;
  bool isEnable;
   final Widget? suffixIcon;
  TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: isEnable,
      controller: controller,
      obscureText: this.isPassword,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        border:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        hintText: placeholder,
      ),
    );
  }
}
