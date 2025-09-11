import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/routes_names.dart';
import 'package:ecomm_app/core/customs/custom_buttons.dart';
import 'package:ecomm_app/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Text('Home')),
        Center(
          child: CustomElevetedButton(
            text: 'Logout',
            onPressed: () {
              AppServices.instance.sharedPreferences.clear();
              GoRouter.of(context).pushReplacement(AppRoutes.login);
            },
            mainColor: AppColors.kMainColor,
            secondColor: AppColors.kWhiteColor,
            relativisticWidth: 0.7,
            relativisticHeight: 0.05,
            circleRadius: 6,
          ),
        ),
      ],
    );
  }
}
