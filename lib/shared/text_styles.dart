import 'package:flutter/material.dart';
import 'sizes.dart';
import 'colors.dart';

class AppTextStyles {
  // Tab text style with optional color and weight
  static TextStyle tab({Color? color, FontWeight? weight}) {
    return TextStyle(
      fontFamily: 'NunitoSans',
      fontSize: AppSizes.fontTab,
      fontWeight: weight ?? FontWeight.w500,
      color: color ?? AppColors.unselectedTab,
    );
  }

  static TextStyle cardTitle = TextStyle(
    fontFamily: 'NunitoSans',
    fontWeight: FontWeight.w600,
    fontSize: AppSizes.fontM,
    color: AppColors.textPrimary,
  );

  static TextStyle cardSubtitle = TextStyle(
    fontFamily: 'NunitoSans',
    fontSize: AppSizes.fontXS,
    color: AppColors.textSecondary,
  );

  static TextStyle badge = TextStyle(
    fontFamily: 'NunitoSans',
    fontSize: AppSizes.fontBadge,
    color: AppColors.white,
    fontWeight: FontWeight.w700,
  );

  static TextStyle appBarTitle = TextStyle(
    fontFamily: 'NunitoSans',
    fontWeight: FontWeight.bold,
    fontSize: AppSizes.fontL,
    color: AppColors.textPrimary,
  );

  static TextStyle searchHint = TextStyle(
    fontFamily: 'NunitoSans',
    fontSize: AppSizes.fontS,
    color: AppColors.textSecondary,
  );

  static TextStyle navBarLabel({bool selected = false}) {
    return TextStyle(
      fontFamily: 'NunitoSans',
      fontSize: AppSizes.fontXS,
      fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
      color: selected ? AppColors.primary : AppColors.unselectedTab,
    );
  }
}
