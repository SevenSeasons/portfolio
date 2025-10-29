import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../shared/colors.dart';
import '../../../shared/text_styles.dart';
import '../../../shared/sizes.dart';

class PortfolioTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabChanged;

  const PortfolioTabs({
    super.key,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ['Project', 'Saved', 'Shared', 'Achievement'];

    return Container(
      color: AppColors.white,
      child: Column(
        children: [
          Row(
            children: tabs.asMap().entries.map((entry) {
              final index = entry.key;
              final title = entry.value;
              final isSelected = selectedIndex == index;

              return Expanded(
                child: InkWell(
                  onTap: () => onTabChanged(index),
                  splashColor: AppColors.primary.withOpacity(0.1),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.tab(
                            color: isSelected ? AppColors.selectedTab : AppColors.unselectedTab,
                            weight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Container(
                          height: AppSizes.tabIndicatorH,
                          width: 40.w,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.selectedTab : Colors.transparent,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Divider(height: 1, color: AppColors.border),
        ],
      ),
    );
  }
}
