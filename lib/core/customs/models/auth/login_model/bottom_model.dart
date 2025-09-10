import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:flutter/material.dart';

class BottomSignModel extends StatelessWidget {
  const BottomSignModel({
    super.key,
    required this.text,
    required this.onTapText,
    required this.onTap,
  });

  final String text;
  final String onTapText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: AppStyles.labelSmall),
        InkWell(
          enableFeedback: false,
          onTap: onTap,
          child: Text(
            onTapText,
            style: AppStyles.titleSmall.copyWith(
              color: AppColors.kMainColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
