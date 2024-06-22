import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:safypower_app/authentication/views/login.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/custom_text_form_field.dart';

class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: screenHeight * 0.10,
                ),
                const CompanyLogo(),
                SizedBox(
                  height: screenHeight * 0.18,
                ),
                Text(
                  "Vérifiez le code",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(
                  height: screenHeight * 0.018,
                ),
                Text(
                  " Veuillez renseigner le code reçu",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(
                  height: screenHeight * 0.05,
                ),
                const Padding(
                  padding:  EdgeInsets.all(8.0),
                  child:  CustomTextFormField(hintText: "-- -- -- -- -- --"),
                ),
                SizedBox(
                  height: screenHeight * 0.05,
                ),
                CustomElevatedButton(elevatedButtonChild: Text(
                        "Envoyer le code de verification",
                        softWrap: false,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ), onPressed: (){
                        // must make changes here
                        Get.snackbar("verified", "I must do something here");

                        Get.to(()=>const LoginScreen());
                      })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
