import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_forms.dart';
import 'package:ecomm_app/core/functions/validations.dart';
import 'package:flutter/material.dart';

class PasswordTextFieldModel extends StatefulWidget {
  const PasswordTextFieldModel({super.key, this.myController, this.hintText});

  final TextEditingController? myController;
  final String? hintText;

  @override
  State<PasswordTextFieldModel> createState() => _PasswordTextFieldModelState();
}

class _PasswordTextFieldModelState extends State<PasswordTextFieldModel> {
  bool passwordVisible = true;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldFormForPassword(
      validator: (val) {
        return validInput(val!, 8, 30, 'password');
      },
      myController: widget.myController,
      obscureText: passwordVisible,
      borderColor: AppColors.kMainColor,
      focusBorderColor: AppColors.kMainColor,
      hintText: widget.hintText,
      prefixIcon: const Icon(Icons.lock_outline),
      onTap: () {
        passwordVisible = !passwordVisible;
        setState(() {});
      },
      sefixIcon: passwordVisible
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined,
      textColor: AppColors.kGrayColor,
      iconColor: AppColors.kGrayColor,
      iconFocusColor: AppColors.kMainColor,
      hintStyle: AppStyles.hintText,
    );
  }
}
