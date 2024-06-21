import 'package:flutter/material.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/custom_signup_with.dart';
import 'package:safypower_app/reuseable/custom_text_form_field.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Column(
        children: [
          const CompanyLogo(),
          const Text("Créer votre compte"),
          const Text("Veuillez renseigner votre numéro de téléphone"),
          const CustomTextFormField(hintText: "number",),
          CustomElevatedButton(elevatedButtonChild: const Text("Envoyer le code de verification"),onPressed: (){},),
          const Text("Sinon, créer un compte avec"),
            Row(
            children: [
              CustomSignUpWith(assetPath: "assets/images/google.png",onPressed: (){},),
              CustomSignUpWith(assetPath: "assets/images/google.png",onPressed: (){},),
              CustomSignUpWith(assetPath: "assets/images/google.png",onPressed: (){},),
            ],
          ),
        ],
  
    );
  }
}
