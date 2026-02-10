import 'dart:developer';

import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api.dart';
import 'package:ecomm_app/data/api/auth_api_impl.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:go_router/go_router.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  final AuthApi _api = AuthApiImpl();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController rePassword = TextEditingController();

  bool signUPValidation() {
    FormState? formState = formKey.currentState;
    if (formState!.validate()) {
      log("Validation Success");
      return true;
    } else {
      log("Validation Failed");
      return false;
    }
  }

  Future<void> signup({
    String username = '',
    required String email,
    required String password,
  }) async {
    emit(SignUpLoading());
    var result = await _api.signup(
      username: username,
      email: email,
      password: password,
    );
    result.fold(
      (user) {
        emit(SignUpSuccess(user: user));
      },
      (error) {
        emit(SignUpFailure(error: error));
      },
    );
  }

  void goToLoginPage(BuildContext context) {
    username.clear();
    email.clear();
    password.clear();
    rePassword.clear();
    GoRouter.of(context).pushReplacement(AppRoutes.login);
  }
}
