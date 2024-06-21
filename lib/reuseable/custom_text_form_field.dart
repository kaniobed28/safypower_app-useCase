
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
      // padding: EdgeInsets.only(left: 20,right: 10),
      decoration: BoxDecoration(

        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(10),
        
        
      ),
      child: Container(
      padding: EdgeInsets.all(0),
      decoration: BoxDecoration(

        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, -3), // changes the position of the shadow
          ),
        ],
        
        
      ),
      child: TextFormField(
        
        decoration:  InputDecoration(
          
          hintText: hintText,
          // I must style hint text here
          hintStyle: const TextStyle(),
          border: InputBorder.none,
        ),
      ),
    ),
    );
  }
}

