import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/core/customs/models/auth/general_text_field_model.dart';
import 'package:flutter/material.dart';

class ResetPasswordBody extends StatelessWidget {
  const ResetPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 120.0),
        child: Column(
          children: [
            VerticalSpace(value: 8),
            Image.asset(AppImages.logo),
            VerticalSpace(value: 2),
            Text('Reset Password', style: AppStyles.titleMedium),
            VerticalSpace(value: 1),
            Opacity(
              opacity: 0.7,
              child: Text(
                'Enter your Email to continue',
                style: AppStyles.labelSmall,
              ),
            ),
            VerticalSpace(value: 3),
            GeneralTextFieldModel(
              icon: const Icon(Icons.email_outlined),
              validateType: 'email',
              hintText: 'Your Email',
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
      ),
    );
  }
}
