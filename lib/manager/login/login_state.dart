part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginSucess extends LoginState {
  final UserModel user;

  const LoginSucess({required this.user});
}

final class LoginFailer extends LoginState {
  final ErrorModel error;

  const LoginFailer({required this.error});
}
