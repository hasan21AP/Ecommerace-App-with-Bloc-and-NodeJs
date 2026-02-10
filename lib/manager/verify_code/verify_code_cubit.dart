import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/data/api/auth_api_impl.dart';
import 'package:ecomm_app/data/models/error_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

part 'verify_code_state.dart';

class VerifyCodeCubit extends Cubit<VerifyCodeState> {
  VerifyCodeCubit() : super(VerifyCodeInitial());

  final AuthApiImpl _api = AuthApiImpl();
  String code = '';

  Future<void> sendCode({required String email, required String code}) async {
    emit(VerifyCodeLoading());
    final response = await _api.sendCode(email: email, code: code);
    response.fold(
      (message) {
        emit(VerifyCodeSuccess(message: message.toString(), code: code));
      },
      (error) {
        emit(VerifyCodeFailure(error: error));
      },
    );
  }

  void goToResetPasswordPage({
    required BuildContext context,
    required String email,
    required String code,
  }) {
    GoRouter.of(
      context,
    ).push(AppRoutes.resetPassword, extra: {email: email, code: code});
  }
}
