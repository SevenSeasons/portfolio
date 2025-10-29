import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../shared/colors.dart';
import '../../../shared/text_styles.dart';
import '../../../shared/sizes.dart';

class PortfolioSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;

  const PortfolioSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.padS,
        vertical: AppSizes.padVS,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.searchBar,
          borderRadius: BorderRadius.circular(AppSizes.brL),
          border: Border.all(color: AppColors.searchBarBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          style: TextStyle(
            fontFamily: 'NunitoSans',
            fontSize: AppSizes.fontS,
          ),
          decoration: InputDecoration(
            hintText: 'Search a project',
            hintStyle: AppTextStyles.searchHint,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.padS,
              vertical: 12.h,
            ),
            suffixIcon: Container(
              margin: EdgeInsets.all(6.w),
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSizes.brM),
              ),
              child: Icon(
                Icons.search,
                color: AppColors.white,
                size: AppSizes.iconS,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
