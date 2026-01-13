import 'package:innov/core/constants/color.dart';
import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  SecondaryButton({super.key, required this.text});
  String text;
  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        height: 50,
        decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(15)
        ),
        child: Center(
          child: Text.rich(
            TextSpan(text: text),
            style: TextStyle(fontSize: 18,color: Colors.white),
          ),
        )
    ) ;
  }
}
