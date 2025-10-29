import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../shared/colors.dart';
import '../../../shared/text_styles.dart';
import '../../../shared/sizes.dart';
import '../models/project_model.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.cardHeight,
      margin: EdgeInsets.symmetric(
        vertical: AppSizes.listMargin,
        horizontal: AppSizes.padS,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.brL),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: AppSizes.shadowBlur,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image - Full height, touches edges
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppSizes.brL),
              bottomLeft: Radius.circular(AppSizes.brL),
            ),
            child: Image.asset(
              project.imageAsset,
              width: AppSizes.imageW,
              height: AppSizes.cardHeight,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: AppSizes.imageW,
                height: AppSizes.cardHeight,
                color: AppColors.border,
                child: Icon(
                  Icons.image_outlined,
                  color: AppColors.unselectedTab,
                  size: 32.sp,
                ),
              ),
            ),
          ),
          // Content - Flexible to prevent overflow
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.cardPadding,
                vertical: AppSizes.padVS,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      project.title,
                      style: AppTextStyles.cardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    project.language,
                    style: AppTextStyles.cardSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    project.author,
                    style: AppTextStyles.cardSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          // Badge with gradient
          Padding(
            padding: EdgeInsets.only(right: AppSizes.cardPadding),
            child: Container(
              width: AppSizes.badgeSize,
              height: AppSizes.badgeSize,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.badgeEnd, AppColors.badgeStart],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppSizes.brS),
              ),
              alignment: Alignment.center,
              child: Text('A', style: AppTextStyles.badge),
            ),
          ),
        ],
      ),
    );
  }
}
