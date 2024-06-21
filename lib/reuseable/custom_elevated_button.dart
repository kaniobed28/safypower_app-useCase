import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final dynamic elevatedButtonChild;
  final VoidCallback? onPressed;
  const CustomElevatedButton({
    super.key,
    required this.elevatedButtonChild,
    required this.onPressed,

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: elevatedButtonChild,);
  }
}