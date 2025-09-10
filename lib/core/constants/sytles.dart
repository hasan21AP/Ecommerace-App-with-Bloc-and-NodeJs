import 'package:ecomm_app/core/constants/colors.dart';
import 'package:ecomm_app/core/constants/fonts.dart';
import 'package:ecomm_app/core/utils/size_config.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static final titleSmall = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.5,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFont,
    color: AppColors.kDisplayLargeColor,
  );
  static final labelSmall = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.6,
    color: AppColors.kGrayColor,
    fontFamily: AppFonts.mainFont,
    fontWeight: FontWeight.w400,
  );
  static final orSeperator = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.6,
    color: AppColors.kGrayColor,
    fontFamily: AppFonts.mainFont,
    fontWeight: FontWeight.w600,
  );
  static final hintText = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.4,
    color: AppColors.kGrayColor,
    fontFamily: AppFonts.mainFont,
    fontWeight: FontWeight.w500,
  );
  static final titleMedium = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2,
    fontWeight: FontWeight.w600,
    fontFamily: AppFonts.mainFont,
    color: AppColors.kDisplayLargeColor,
  );
  static final titleLarge = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2.2,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.mainFont,
  );
  static final price = TextStyle(
    fontSize: SizeConfig.defaultSize! * 2,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.mainFont,
  );
  static final preview = TextStyle(
    fontSize: SizeConfig.defaultSize! * 1.5,
    fontWeight: FontWeight.w700,
    fontFamily: AppFonts.mainFont,
    color: AppColors.kDisplayLargeColor,
  );
}
