import 'dart:developer';

import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api.dart';
import 'package:ecomm_app/data/api/auth_api_impl.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final AuthApi _api = AuthApiImpl();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  bool loginValidation() {
    FormState? formState = formKey.currentState;
    if (formState!.validate()) {
      log("Validation Success");
      return true;
    } else {
      log("Validation Failed");
      return false;
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    var result = await _api.login(email: email, password: password);
    result.fold(
      (user) {
        emit(LoginSucess(user: user));
      },
      (error) {
        emit(LoginFailer(error: error));
      },
    );
  }

  Future<void> googleLogin() async {
    emit(LoginLoading());
    var result = await _api.googleLogin();
    result.fold(
      (user) {
        emit(LoginSucess(user: user));
      },
      (error) {
        emit(LoginFailer(error: error));
      },
    );
  }

  void goToHomePage(BuildContext context) {
    email.clear();
    password.clear();
    GoRouter.of(context).pushReplacement(AppRoutes.home);
  }

  void goToForgotPasswordPage(BuildContext context) {
    GoRouter.of(context).pushReplacement(AppRoutes.forgotPassword);
  }
}
