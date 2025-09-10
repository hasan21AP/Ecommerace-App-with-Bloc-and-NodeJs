import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/screens/widgets/auth/login_body.dart';
import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.kWhiteColor,
      body: SafeArea(child: LoginBody()),
    );
  }
}
