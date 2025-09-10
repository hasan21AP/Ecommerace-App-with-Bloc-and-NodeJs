import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api.dart';
import 'package:ecomm_app/data/models/user_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final AuthApi authApi = AuthApi();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    var result = await authApi.login(email: email, password: password);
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
    GoRouter.of(context).pushReplacement(AppRoutes.home);
  }
}
