import 'package:flutter/material.dart';
import 'package:safypower_app/authentication/views/main.dart';
import 'package:safypower_app/reuseable/company_logo.dart';

class Home extends StatelessWidget {
  const Home({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body:  Center(
        child: AuthScreen(),
      ),
      
    );
  }
}
