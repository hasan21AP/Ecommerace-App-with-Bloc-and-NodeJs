import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_buttons.dart';
import 'package:flutter/material.dart';

class ElevatedIconButtonModel extends StatelessWidget {
  const ElevatedIconButtonModel({
    super.key,
    this.text,
    this.icon,
    required this.onPressed,
    required this.horizontalPadding,
  });

  final String? text;
  final IconData? icon;
  final void Function() onPressed;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return CustomSignInButton(
      elevation: 0,
      text: text,
      textStyle: AppStyles.titleSmall,
      mainColor: AppColors.kTransparentColor,
      secondColor: AppColors.kGrayColor,
      iconData: icon,
      relativisticWidth: 0.9,
      relativisticHeight: .07,
      circleRadius: 6,
      iconSize: 20,
      iconColor: AppColors.kMainColor,
      borderWidth: 1,
      borderColor: AppColors.kLightColor,
      onPressed: onPressed,
    );
  }
}
