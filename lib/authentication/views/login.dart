import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:safypower_app/authentication/views/verify_code.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/custom_signup_with.dart';
import 'package:safypower_app/reuseable/custom_text_form_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //  double screenHeight = MediaQuery.of(context).size.height;

// I dont know why if I use screenHeight with the formKey, the keyboard cant stay on.
// I must find out later.

    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const CompanyLogo(),
                Text(
                  "Connectez-vous",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(
                  "Veuillez renseigner votre numéro de téléphone",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                //  SizedBox(height: screenHeight*0.2),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Form(
                    key: formKey,
                    child: const CustomTextFormField(
                      prefixIcon: Icon(Icons.person),
                      hintText: " Numéro de téléphone",
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomElevatedButton(
                    elevatedButtonChild: Text(
                      "Se Connecter",
                      softWrap: false,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                      Get.snackbar("Code de verification envoyé",
                          "Vérification envoyée au téléphone.");
                      Get.to(() => const VerifyCodeScreen());
                      }
                    },
                  ),
                ),
                Text(
                  "Ou continuer avec",
                  style: Theme.of(context).textTheme.bodyLarge,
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
