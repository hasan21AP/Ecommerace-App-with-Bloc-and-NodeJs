import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/screens/view/auth/admin_view.dart';
import 'package:ecomm_app/screens/view/auth/login_view.dart';
import 'package:ecomm_app/screens/view/auth/reset_password_view.dart';
import 'package:ecomm_app/screens/view/auth/sign_up_view.dart';
import 'package:ecomm_app/screens/view/home/home_view.dart';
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
        path: AppRoutes.resetPassword,
        builder: (context, state) => const ResetPasswordView(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeView(),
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
