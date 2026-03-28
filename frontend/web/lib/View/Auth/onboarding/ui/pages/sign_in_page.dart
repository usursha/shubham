import 'package:flutter/material.dart';
import 'package:ops360/View/Auth/onboarding/ui/comps/sign_in_content.dart';

class SignInPage extends StatelessWidget {
  static const String route = '/login';

  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SignInContent();
  }
}
