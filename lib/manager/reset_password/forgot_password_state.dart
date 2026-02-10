part of 'reset_password_cubit.dart';

sealed class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object> get props => [];
}

final class ForgotPasswordInitial extends ForgotPasswordState {}

final class ForgotPasswordLoading extends ForgotPasswordState {}

final class ForgotPasswordSuccess extends ForgotPasswordState {
  final UserModel userModel;

  const ForgotPasswordSuccess({required this.userModel});
}

final class ForgotPasswordFailare extends ForgotPasswordState {
  final ErrorModel error;

  const ForgotPasswordFailare({required this.error});
}
