import 'package:innov/core/constants/color.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
   PrimaryButton({super.key, required this.text, this.onPressed, this.loader,this.isLoading=false});
  final String text;
  final void Function()? onPressed;
  final Widget? loader;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: !isLoading?onPressed:null,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 50,
        decoration: BoxDecoration(
          color: primary,
            borderRadius: BorderRadius.circular(15)
        ),
        child: Center(
          child: !isLoading?Text.rich(
            TextSpan(text: text),
            style: TextStyle(fontSize: 18,color: Colors.white),
          ):loader,
        )
      ),
    ) ;
  }
}
