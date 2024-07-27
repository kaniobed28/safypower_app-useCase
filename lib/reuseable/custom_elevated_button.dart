import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final dynamic elevatedButtonChild;
  final VoidCallback? onPressed;
  final Color?  buttonColor;

  // final Key? formKey;
  const CustomElevatedButton({
    super.key,
    required this.elevatedButtonChild,
    required this.onPressed,
    this.buttonColor,
    // this.formKey
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // key: formKey,
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15), 
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10,top: 10,left: 0,right: 0),
        child: elevatedButtonChild,
      ),
      
    );
  }
}
