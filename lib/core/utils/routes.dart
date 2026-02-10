import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/manager/verify_code/verify_code_cubit.dart';
import 'package:ecomm_app/screens/view/auth/admin_view.dart';
import 'package:ecomm_app/screens/view/auth/login_view.dart';
import 'package:ecomm_app/screens/view/auth/forgot_password_view.dart';
import 'package:ecomm_app/screens/view/auth/reset_password_view.dart';
import 'package:ecomm_app/screens/view/auth/sign_up_view.dart';
import 'package:ecomm_app/screens/view/auth/verify_code_view.dart';
import 'package:ecomm_app/screens/view/home/home_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class Routes {
  static final routes = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignUpView(),
      ),
      GoRoute(
        path: AppRoutes.admin,
        builder: (context, state) => const AdminView(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: AppRoutes.verifyCode,
        builder: (context, state) => BlocProvider(
          create: (context) => VerifyCodeCubit(),
          child: VerifyCodeView(email: state.extra as String),
        ),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => BlocProvider(
          create: (context) => VerifyCodeCubit(),
          child: ResetPasswordView(info: state.extra as Map<String, String>),
        ),
      ),
    ],
    redirect: (context, state) async {
      if (AppServices.instance.sharedPreferences.getString("token") != null) {
        return AppRoutes.home;
      }
      return null;
    },
  );
}
