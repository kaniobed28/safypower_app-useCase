import 'package:flutter/material.dart';

class CompanyLogo extends StatelessWidget {
  const CompanyLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // remember to make adjustment for it to fit the usecase
    return const CircleAvatar(
      radius: 80,
      backgroundImage: AssetImage("assets/images/logosite.png"),
    );
  }
}