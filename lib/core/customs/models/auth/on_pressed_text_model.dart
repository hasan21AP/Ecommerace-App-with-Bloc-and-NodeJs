import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:flutter/material.dart';

class OnPresseTextModel extends StatelessWidget {
  const OnPresseTextModel({super.key, required this.text, required this.onTap});

  final String text;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      enableFeedback: false,
      onTap: onTap,
      child: Text(
        text,
        style: AppStyles.titleSmall.copyWith(
          color: AppColors.kMainColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
