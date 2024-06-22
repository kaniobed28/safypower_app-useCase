
import 'package:flutter/material.dart';

class CustomSignUpWith extends StatelessWidget {
  final String assetPath;
  final VoidCallback onPressed;
  const CustomSignUpWith({
    super.key,
    required this.assetPath,
    required this.onPressed
  });

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onPressed,
      child: CircleAvatar(
        backgroundColor: Colors.white,
        foregroundImage:  AssetImage(assetPath),
      ),
    );
  }
}


