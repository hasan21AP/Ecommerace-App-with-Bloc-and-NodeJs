import 'package:ecomm_app/core/services/services.dart';
import 'package:ecomm_app/core/utils/routes.dart';
import 'package:ecomm_app/core/utils/size_config.dart';
import 'package:ecomm_app/manager/login/login_cubit.dart';
import 'package:ecomm_app/manager/reset_password/reset_password_cubit.dart';
import 'package:ecomm_app/manager/sign_up/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppServices.instance.init();
  runApp(const EcommApp());
}

class EcommApp extends StatelessWidget {
  const EcommApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SignUpCubit()),
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => ForgotPasswordCubit()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: Routes.routes,
      ),
    );
  }
}
