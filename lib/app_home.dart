import 'package:flutter/material.dart';
import 'package:safypower_app/authentication/views/main.dart';

class Home extends StatelessWidget {
  const Home({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Scaffold(
        body:  Center(
          child: AuthScreen(),
        ),
        
      ),
    );
  }
}
