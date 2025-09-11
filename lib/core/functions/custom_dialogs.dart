import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_buttons.dart';
import 'package:ecomm_app/core/customs/custom_spaces.dart';
import 'package:flutter/material.dart';

void errorDialog({required BuildContext context, required String message}) {
  AwesomeDialog(
    dialogType: DialogType.error,
    context: context,
    title: "Error",
    titleTextStyle: AppStyles.titleMedium,
    body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Error", style: AppStyles.titleMedium),
        Text(message, style: AppStyles.titleSmall),
        VerticalSpace(value: 2),
      ],
    ),
  ).show();
}

void successDialog({
  required BuildContext context,
  required void Function() onPressed,
}) {
  AwesomeDialog(
    dialogType: DialogType.success,
    dismissOnTouchOutside: false,
    context: context,
    title: "Success",
    titleTextStyle: AppStyles.titleMedium,
    btnOk: CustomElevetedButton(
      text: "Ok",
      textStyle: AppStyles.titleMedium,
      mainColor: AppColors.kMainColor,
      secondColor: AppColors.kWhiteColor,
      relativisticWidth: 0.5,
      relativisticHeight: .07,
      circleRadius: 6,
      onPressed: onPressed,
    ),
    body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Success", style: AppStyles.titleMedium),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            "We sent a link to your email, please check",
            style: AppStyles.titleSmall,
          ),
        ),
        VerticalSpace(value: 2),
      ],
    ),
  ).show();
}
