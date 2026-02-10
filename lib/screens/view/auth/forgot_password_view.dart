import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/screens/widgets/auth/forgot_password_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            GoRouter.of(context).pushReplacement(AppRoutes.login);
          },
          enableFeedback: false,
          child: const Icon(Icons.navigate_before),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.kMainColor,
        elevation: 0.0,
      ),
      body: SafeArea(child: ForgotPasswordBody()),
    );
  }
}
