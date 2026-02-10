import 'dart:developer';

import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/screens/widgets/auth/verify_code_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class VerifyCodeView extends StatelessWidget {
  const VerifyCodeView({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    log("Email: $email");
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
      body: SafeArea(child: VerifyCodeBody(email: email)),
    );
  }
}
