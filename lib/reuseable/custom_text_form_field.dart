
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final Icon? prefixIcon;
  const CustomTextFormField({
    
    super.key,
    required this.hintText,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(10),
        
      ),
      child: TextFormField(
        decoration:  InputDecoration(
          hintText: hintText,
          // I must style hint text here
          hintStyle: const TextStyle(),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

