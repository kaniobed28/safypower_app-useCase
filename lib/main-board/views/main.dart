import 'package:flutter/material.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';

class MainBoard extends StatelessWidget {
  const MainBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const SizedBox(
                  height: 60,
                ),
                const CompanyLogo(),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'SAFYPOWER',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(
                  height: 100,
                ),
                CustomElevatedButton(
                    elevatedButtonChild: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.qr_code_scanner),
                        Text('Flashez le QR code'),
                      ],
                    ),
                    onPressed: () {}),
                CustomElevatedButton(
                    elevatedButtonChild: Text("Comment ça marche?"),
                    onPressed: () {}),
              ]),
        ),
        // ),
      ),
    );
  }
}
