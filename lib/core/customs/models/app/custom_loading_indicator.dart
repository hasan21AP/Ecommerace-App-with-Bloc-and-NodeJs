import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/utils/size_config.dart';
import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.screenWidth!,
      height: SizeConfig.screenHeight!,
      color: AppColors.kBlackColor.withValues(alpha: 0.5),
      child: Center(
        child: const CircularProgressIndicator(color: AppColors.kMainColor),
      ),
    );
  }
}
