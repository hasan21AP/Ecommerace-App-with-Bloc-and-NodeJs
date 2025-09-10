import 'dart:developer';

import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:go_router/go_router.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  final AuthApi authApi = AuthApi();
  GlobalKey<FormState> usernameKey = GlobalKey<FormState>();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  GlobalKey<FormState> rePasswordKey = GlobalKey<FormState>();
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController rePassword = TextEditingController();

  bool signUPValidation() {
    FormState? usernameState = usernameKey.currentState;
    FormState? emailState = emailKey.currentState;
    FormState? passwordState = passwordKey.currentState;
    FormState? rePasswordState = rePasswordKey.currentState;
    log("Username: $usernameState");
    log("Email: $emailState");
    if (usernameState!.validate() &&
        emailState!.validate() &&
        passwordState!.validate() &&
        rePasswordState!.validate()) {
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
    var result = await authApi.signup(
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
    GoRouter.of(context).pushReplacement(AppRoutes.login);
  }
}
