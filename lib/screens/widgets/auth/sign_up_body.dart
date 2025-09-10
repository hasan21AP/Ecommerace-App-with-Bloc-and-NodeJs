import 'dart:developer';

import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/core/utils/size_config.dart';
import 'package:ecomm_app/core/customs/models/auth/general_text_field_model.dart';
import 'package:ecomm_app/core/customs/models/auth/login_model/bottom_model.dart';
import 'package:ecomm_app/core/customs/models/auth/password_text_field_model.dart';
import 'package:ecomm_app/core/customs/models/button_models/button_model.dart';
import 'package:ecomm_app/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: BlocConsumer<SignUpCubit, SignUpState>(
          listener: (context, state) {
            final controller = context.read<SignUpCubit>();

            if (state is SignUpSuccess) {
              log("Model: ${state.user}");
              controller.username.clear();
              controller.email.clear();
              controller.password.clear();
              controller.rePassword.clear();
              controller.goToLoginPage(context);
            }
            if (state is SignUpFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.error,
                    style: AppStyles.titleSmall.copyWith(
                      color: AppColors.kWhiteColor,
                    ),
                  ),
                  duration: const Duration(seconds: 5),
                  backgroundColor: AppColors.kMainColor,
                ),
              );
            }
          },
          builder: (context, state) {
            final controller = context.read<SignUpCubit>();
            log("Email ${controller.emailKey.currentState}");
            return Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  children: [
                    VerticalSpace(value: 8),
                    Image.asset(AppImages.logo),
                    VerticalSpace(value: 2),
                    Text('Let’s Get Started', style: AppStyles.titleMedium),
                    VerticalSpace(value: 1),
                    Opacity(
                      opacity: 0.7,
                      child: Text(
                        'Create an new account',
                        style: AppStyles.labelSmall,
                      ),
                    ),
                    VerticalSpace(value: 3),
                    GeneralTextFieldModel(
                      icon: const Icon(Icons.person_2_outlined),
                      validateType: 'username',
                      hintText: 'Full Name',
                      keyboardType: TextInputType.name,
                      key: controller.usernameKey,
                      myController: controller.username,
                    ),
                    const VerticalSpace(value: 1),
                    GeneralTextFieldModel(
                      icon: const Icon(Icons.email_outlined),
                      validateType: 'email',
                      hintText: 'Your Email',
                      keyboardType: TextInputType.emailAddress,
                      key: controller.emailKey,
                      myController: controller.email,
                    ),
                    const VerticalSpace(value: 1),
                    PasswordTextFieldModel(
                      hintText: 'Password',
                      validateType: 'password',
                      key: controller.passwordKey,
                      myController: controller.password,
                    ),
                    const VerticalSpace(value: 1),
                    PasswordTextFieldModel(
                      hintText: 'Re-Password',
                      validateType: 'password',
                      key: controller.rePasswordKey,
                      myController: controller.rePassword,
                    ),
                    const VerticalSpace(value: 2),
                    ElevatedButtonModel(
                      text: 'Sign Up',
                      onPressed: () async {
                        if (controller.signUPValidation() &&
                            controller.password.text ==
                                controller.rePassword.text) {
                          await controller.signup(
                            username: controller.username.text,
                            email: controller.email.text,
                            password: controller.password.text,
                          );
                        }
                      },
                    ),
                    const VerticalSpace(value: 2),
                    BottomSignModel(
                      text: 'have a account?',
                      onTapText: ' Login',
                      onTap: () {
                        GoRouter.of(context).pushReplacement(AppRoutes.login);
                      },
                    ),
                    const VerticalSpace(value: 1),
                    BottomSignModel(
                      text: 'Are you Admin? ',
                      onTapText: 'Admin',
                      onTap: () {
                        GoRouter.of(context).pushReplacement(AppRoutes.admin);
                      },
                    ),
                  ],
                ),
                if (state is SignUpLoading)
                  Container(
                    width: SizeConfig.screenWidth!,
                    height: SizeConfig.screenHeight!,
                    color: AppColors.kBlackColor.withValues(alpha: 0.5),
                    child: Center(
                      child: const CircularProgressIndicator(
                        color: AppColors.kMainColor,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
