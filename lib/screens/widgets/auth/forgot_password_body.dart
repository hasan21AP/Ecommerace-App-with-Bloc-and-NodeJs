import 'dart:developer';

import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/core/customs/models/app/custom_loading_indicator.dart';
import 'package:ecomm_app/core/customs/models/auth/general_text_field_models.dart';
import 'package:ecomm_app/core/customs/models/button_models/button_model.dart';
import 'package:ecomm_app/manager/reset_password/reset_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordBody extends StatelessWidget {
  const ForgotPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 120.0),
        child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
          listener: (context, state) {
            final controller = context.read<ForgotPasswordCubit>();
            if (state is ForgotPasswordSuccess) {
              log("Model: ${state.userModel.email}");
              controller.goToVerifyCodePage(
                context: context,
                email: state.userModel.email!,
              );
            }
            if (state is ForgotPasswordFailare) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.error.message,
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
            final controller = context.read<ForgotPasswordCubit>();
            return Stack(
              children: [
                Form(
                  key: controller.formKey,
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
                      const VerticalSpace(value: 3),
                      EmailTextFieldModel(myController: controller.email),
                      const VerticalSpace(value: 2),
                      ElevatedButtonModel(
                        text: "Send code",
                        onPressed: () async {
                          if (controller.resetValidation()) {
                            await controller.sendEmail(
                              email: controller.email.text,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                if (state is ForgotPasswordLoading) CustomLoadingIndicator(),
              ],
            );
          },
        ),
      ),
    );
  }
}
