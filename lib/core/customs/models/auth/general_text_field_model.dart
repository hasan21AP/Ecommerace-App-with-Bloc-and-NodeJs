import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_forms.dart';
import 'package:ecomm_app/core/functions/validations.dart';
import 'package:flutter/material.dart';

class GeneralTextFieldModel extends StatelessWidget {
  const GeneralTextFieldModel({
    super.key,
    this.formKey,
    this.myController,
    this.hintText,
    this.validateType,
    this.keyboardType,
    this.icon,
  });

  final GlobalKey<FormState>? formKey;
  final TextEditingController? myController;
  final String? hintText;
  final String? validateType;
  final TextInputType? keyboardType;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return CustomTextFieldFormForEmail(
      formKey: formKey,
      validator: (val) {
        return validInput(val, 7, 30, validateType!);
      },
      myController: myController,
      borderColor: AppColors.kMainColor,
      focusBorderColor: AppColors.kMainColor,
      hintText: hintText,
      icon: icon,
      textColor: AppColors.kGrayColor,
      iconColor: AppColors.kGrayColor,
      iconFocusColor: AppColors.kMainColor,
      keyboardType: keyboardType,
      hintStyle: AppStyles.hintText,
    );
  }
}
