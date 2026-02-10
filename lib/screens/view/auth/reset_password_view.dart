import 'dart:developer';

import 'package:ecomm_app/screens/widgets/auth/reset_password_body.dart';
import 'package:flutter/material.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key, required this.info});

  final Map<String, String> info;

  @override
  Widget build(BuildContext context) {
    log("Email: ${info['email']} , Code: ${info['code']}");
    return Scaffold(
      body: SafeArea(
        child: ResetPasswordBody(
          email: info['email'] ?? '',
          code: info['email'] ?? '',
        ),
      ),
    );
  }
}
