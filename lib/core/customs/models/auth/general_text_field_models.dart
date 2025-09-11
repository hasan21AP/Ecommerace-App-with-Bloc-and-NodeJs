import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/sytles.dart';
import 'package:ecomm_app/core/customs/custom_forms.dart';
import 'package:ecomm_app/core/functions/validations.dart';
import 'package:flutter/material.dart';

class UsernameTextFieldModel extends StatelessWidget {
  const UsernameTextFieldModel({super.key, this.myController});

  final TextEditingController? myController;

  @override
  Widget build(BuildContext context) {
    return CustomTextFieldFormForEmail(
      validator: (val) {
        return validInput(val!, 1, 30, 'username');
      },
      myController: myController,
      borderColor: AppColors.kMainColor,
      focusBorderColor: AppColors.kMainColor,
      hintText: 'Full Name',
      icon: const Icon(Icons.person_2_outlined),
      textColor: AppColors.kGrayColor,
      iconColor: AppColors.kGrayColor,
      iconFocusColor: AppColors.kMainColor,
      keyboardType: TextInputType.name,
      hintStyle: AppStyles.hintText,
    );
  }
}

class EmailTextFieldModel extends StatelessWidget {
  const EmailTextFieldModel({super.key, this.myController});

  final TextEditingController? myController;

  @override
  Widget build(BuildContext context) {
    return CustomTextFieldFormForEmail(
      validator: (val) {
        return validInput(val!, 7, 30, 'email');
      },
      myController: myController,
      borderColor: AppColors.kMainColor,
      focusBorderColor: AppColors.kMainColor,
      hintText: 'Your Email',
      icon: const Icon(Icons.email_outlined),
      textColor: AppColors.kGrayColor,
      iconColor: AppColors.kGrayColor,
      iconFocusColor: AppColors.kMainColor,
      keyboardType: TextInputType.emailAddress,
      hintStyle: AppStyles.hintText,
    );
  }
}
