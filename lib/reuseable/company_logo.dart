import 'package:flutter/material.dart';

class CompanyLogo extends StatelessWidget {
  const CompanyLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // remember to make adjustment for it to fit the usecase
    return  Container(
      decoration:  BoxDecoration(shape: BoxShape.circle,
       border: Border.all(
                color: Colors.grey.shade200, // Change the border color as needed
                width: 2.0, // Adjust the width of the border
              ),),
      
      child: Container(
      decoration:  BoxDecoration(shape: BoxShape.circle,
       border: Border.all(
                color: const Color.fromARGB(255, 193, 192, 192).withOpacity(0.5), // Change the border color as needed
                width: 0.50, // Adjust the width of the border
              ),),
      
      child:  CircleAvatar(
        radius: 80,
        backgroundImage: const AssetImage("assets/images/Logo_real.png"),
        backgroundColor: Colors.grey.shade200,
      ),
    ),
    );
  }
}