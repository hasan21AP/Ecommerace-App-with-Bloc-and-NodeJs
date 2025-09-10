import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_forms.dart';
import 'package:ecomm_app/core/functions/validations.dart';
import 'package:flutter/material.dart';

class PasswordTextFieldModel extends StatefulWidget {
  const PasswordTextFieldModel({
    super.key,
    this.formKey,
    this.myController,
    this.hintText,
    this.validateType,
  });

  final GlobalKey<FormState>? formKey;
  final TextEditingController? myController;
  final String? hintText;
  final String? validateType;

  @override
  State<PasswordTextFieldModel> createState() => _PasswordTextFieldModelState();
}

class _PasswordTextFieldModelState extends State<PasswordTextFieldModel> {
  bool passwordVisible = true;
  @override
  Widget build(BuildContext context) {
    return CustomTextFieldFormForPassword(
      formKey: widget.formKey,
      validator: (val) {
        return validInput(val!, 8, 30, widget.validateType!);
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
