import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:safypower_app/authentication/views/verify_code.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/custom_signup_with.dart';
import 'package:safypower_app/reuseable/custom_text_form_field.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
   final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: screenHeight * 0.15,
              ),
              // space between the top and the logo
              const CompanyLogo(),
              // space between the logo and Créer votre compte
              SizedBox(
                height: screenHeight * 0.04,
              ),
              Text(
                "Créer votre compte",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(
                height: screenHeight * 0.018,
              ),
              Text(
                "Veuillez renseigner votre numéro de téléphone",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              SizedBox(
                height: screenHeight * 0.05,
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: CustomTextFormField(prefixIcon: Icon(Icons.person),
                  hintText: " Numéro de téléphone",
                ),
              ),
              SizedBox(
                height: screenHeight * 0.04,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomElevatedButton(
                  elevatedButtonChild: Text(
                    "Envoyer le code de verification",
                    softWrap: false,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Get.snackbar("Code de verification envoyé", "Vérification envoyée au téléphone.");
                      Get.to(() =>const VerifyCodeScreen());
                    }
                  },
                ),
              ),
              SizedBox(
                height: screenHeight * 0.04,
              ),
              Text(
                "Sinon, créer un compte avec",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(
                height: screenHeight * 0.04,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 50,
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomSignUpWith(
                          assetPath: "assets/images/google.png",
                          onPressed: () {},
                        ),
                        CustomSignUpWith(
                          assetPath: "assets/images/google.png",
                          onPressed: () {},
                        ),
                        CustomSignUpWith(
                          assetPath: "assets/images/google.png",
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 50,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
