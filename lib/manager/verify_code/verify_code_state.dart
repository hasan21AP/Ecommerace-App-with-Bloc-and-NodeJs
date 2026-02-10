part of 'verify_code_cubit.dart';

sealed class VerifyCodeState extends Equatable {
  const VerifyCodeState();

  @override
  List<Object> get props => [];
}

final class VerifyCodeInitial extends VerifyCodeState {}

final class VerifyCodeLoading extends VerifyCodeState {}

final class VerifyCodeSuccess extends VerifyCodeState {
  final String message;
  final String code;
  const VerifyCodeSuccess({required this.message, required this.code});
}

final class VerifyCodeFailure extends VerifyCodeState {
  final ErrorModel error;
  const VerifyCodeFailure({required this.error});
}
