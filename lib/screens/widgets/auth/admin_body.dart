import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/core/customs/models/auth/general_text_field_model.dart';
import 'package:ecomm_app/core/customs/models/auth/login_model/bottom_model.dart';
import 'package:ecomm_app/core/customs/models/auth/password_text_field_model.dart';
import 'package:ecomm_app/core/customs/models/button_models/button_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminBody extends StatelessWidget {
  const AdminBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 120.0),
          child: Column(
            children: [
              VerticalSpace(value: 8),
              Image.asset(AppImages.logo),
              VerticalSpace(value: 2),
              Text('Welcome to E-com', style: AppStyles.titleMedium),
              VerticalSpace(value: 1),
              Opacity(
                opacity: 0.7,
                child: Text('Login as admin', style: AppStyles.labelSmall),
              ),
              VerticalSpace(value: 3),
              GeneralTextFieldModel(
                icon: const Icon(Icons.email_outlined),
                validateType: 'email',
                hintText: 'Your Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const VerticalSpace(value: 1),
              PasswordTextFieldModel(),
              const VerticalSpace(value: 2),
              ElevatedButtonModel(text: 'Login', onPressed: () {}),
              const VerticalSpace(value: 2),
              BottomSignModel(
                text: 'have a account?',
                onTapText: ' Login',
                onTap: () {
                  GoRouter.of(context).go(AppRoutes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
