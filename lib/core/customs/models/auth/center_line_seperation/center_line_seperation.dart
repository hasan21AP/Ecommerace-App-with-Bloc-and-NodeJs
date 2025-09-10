import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_forms.dart';
import 'package:flutter/material.dart';

class LineSeparetionContainer extends StatelessWidget {
  const LineSeparetionContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Flexible(
          flex: 2,
          child: Padding(
            padding: EdgeInsets.only(right: 18),
            child: CustomLineContainer(color: AppColors.kLightColor),
          ),
        ),
        Flexible(flex: 1, child: Text('OR', style: AppStyles.orSeperator)),
        const Flexible(
          flex: 2,
          child: Padding(
            padding: EdgeInsets.only(left: 18),
            child: CustomLineContainer(color: AppColors.kLightColor),
          ),
        ),
      ],
    );
  }
}
