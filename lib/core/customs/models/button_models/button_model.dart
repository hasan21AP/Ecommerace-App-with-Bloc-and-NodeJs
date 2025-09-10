import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_buttons.dart';
import 'package:flutter/material.dart';

class ElevatedButtonModel extends StatelessWidget {
  const ElevatedButtonModel({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomElevetedButton(
      text: text,
      textStyle: AppStyles.titleSmall,
      mainColor: AppColors.kMainColor,
      secondColor: AppColors.kWhiteColor,
      relativisticWidth: 0.9,
      relativisticHeight: .07,
      circleRadius: 6,
      onPressed: onPressed,
    );
  }
}
