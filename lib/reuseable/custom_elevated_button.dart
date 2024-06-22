import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final dynamic elevatedButtonChild;
  final VoidCallback? onPressed;
  // final Key? formKey;
  const CustomElevatedButton({
    super.key,
    required this.elevatedButtonChild,
    required this.onPressed,
    // this.formKey
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // key: formKey,
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), 
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: elevatedButtonChild,
      ),
      
    );
  }
}
