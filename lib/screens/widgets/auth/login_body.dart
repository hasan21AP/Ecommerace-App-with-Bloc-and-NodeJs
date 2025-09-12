import 'dart:developer';

import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/core/utils/size_config.dart';
import 'package:ecomm_app/core/customs/models/auth/center_line_seperation/center_line_seperation.dart';
import 'package:ecomm_app/core/customs/models/auth/general_text_field_models.dart';
import 'package:ecomm_app/core/customs/models/auth/login_model/bottom_model.dart';
import 'package:ecomm_app/core/customs/models/auth/on_pressed_text_model.dart';
import 'package:ecomm_app/core/customs/models/auth/password_text_field_model.dart';
import 'package:ecomm_app/core/customs/models/button_models/button_model.dart';
import 'package:ecomm_app/core/customs/models/button_models/icon_button_model.dart';
import 'package:ecomm_app/manager/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            final controller = context.read<LoginCubit>();
            if (state is LoginSucess) {
              log("Model: ${state.user.email}");
              controller.goToHomePage(context);
            }
            if (state is LoginFailer) {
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
            final controller = context.read<LoginCubit>();
            return Stack(
              children: [
                Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      VerticalSpace(value: 8),
                      Image.asset(AppImages.logo),
                      VerticalSpace(value: 2),
                      Text('Welcome to E-com', style: AppStyles.titleMedium),
                      VerticalSpace(value: 1),
                      Opacity(
                        opacity: 0.7,
                        child: Text(
                          'Login to continue',
                          style: AppStyles.labelSmall,
                        ),
                      ),
                      VerticalSpace(value: 3),
                      EmailTextFieldModel(myController: controller.email),
                      const VerticalSpace(value: 1),
                      PasswordTextFieldModel(
                        hintText: 'Password',
                        myController: controller.password,
                      ),
                      const VerticalSpace(value: 2),
                      ElevatedButtonModel(
                        text: 'Login',
                        onPressed: () async {
                          if (controller.loginValidation()) {
                            await controller.login(
                              email: controller.email.text,
                              password: controller.password.text,
                            );
                          }
                        },
                      ),
                      const VerticalSpace(value: 1),
                      LineSeparetionContainer(),
                      const VerticalSpace(value: 2),
                      ElevatedIconButtonModel(
                        onPressed: () async {
                          await controller.googleLogin();
                        },
                        text: 'Login with Google',
                        icon: FontAwesomeIcons.google,
                        horizontalPadding: SizeConfig.screenWidth! * 0.22,
                      ),
                      const VerticalSpace(value: 2),
                      OnPresseTextModel(
                        text: 'Forgot Password?',
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pushReplacement(AppRoutes.resetPassword);
                        },
                      ),
                      const VerticalSpace(value: 1),
                      BottomSignModel(
                        text: 'Don’t have a account?',
                        onTapText: ' Register',
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pushReplacement(AppRoutes.signup);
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
                ),
                if (state is LoginLoading)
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
