import 'dart:developer';

import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api_impl.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(ForgotPasswordInitial());

  final AuthApiImpl _authApiImpl = AuthApiImpl();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();

  bool resetValidation() {
    FormState? formState = formKey.currentState;
    if (formState!.validate()) {
      log("Validation Success");
      return true;
    } else {
      log("Validation Failed");
      return false;
    }
  }

  Future<void> sendEmail({required String email}) async {
    emit(ForgotPasswordLoading());
    final result = await _authApiImpl.sendEmail(email: email);
    result.fold(
      (userModel) => emit(ForgotPasswordSuccess(userModel: userModel)),
      (error) => emit(ForgotPasswordFailare(error: error)),
    );
  }

  void goToVerifyCodePage({
    required BuildContext context,
    required String email,
  }) {
    GoRouter.of(context).pushReplacement(AppRoutes.verifyCode, extra: email);
  }
}
