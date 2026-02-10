import 'dart:developer';

import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/images.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:ecomm_app/manager/verify_code/verify_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class VerifyCodeBody extends StatelessWidget {
  const VerifyCodeBody({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: BlocConsumer<VerifyCodeCubit, VerifyCodeState>(
        listener: (context, state) {
          final controller = context.read<VerifyCodeCubit>();

          if (state is VerifyCodeSuccess) {
            log("Model: ${state.message}");
            state.message;
            controller.goToResetPasswordPage(
              context: context,
              email: email,
              code: controller.code,
            );
          }
          if (state is VerifyCodeFailure) {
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
          final controller = context.read<VerifyCodeCubit>();
          return Stack(
            children: [
              Column(
                children: [
                  const VerticalSpace(value: 5),
                  Image.asset(AppImages.logo),
                  const VerticalSpace(value: 2),
                  Text('Welcome to E-com', style: AppStyles.titleMedium),
                  const VerticalSpace(value: 1),
                  Opacity(
                    opacity: 0.7,
                    child: Text(
                      'Type the code we sent to your email',
                      style: AppStyles.labelSmall,
                    ),
                  ),
                  const VerticalSpace(value: 3),
                  OtpTextField(
                    numberOfFields: 6,
                    borderColor: AppColors.kMainColor,
                    borderRadius: BorderRadius.circular(10),
                    fieldWidth: 50,
                    showFieldAsBox: true,
                    focusedBorderColor: AppColors.kMainColor,
                    onSubmit: (String code) async {
                      controller.code = code;
                      log("Code : ${controller.code}");
                      log("Code: $code");
                      await controller.sendCode(code: code, email: email);
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
