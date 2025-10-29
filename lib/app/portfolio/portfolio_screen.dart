import 'package:design/app/portfolio/widgets/portfolio_navbar.dart';
import 'package:design/app/portfolio/widgets/project_card.dart';
import 'package:design/app/portfolio/widgets/search_bar.dart';
import 'package:design/app/portfolio/widgets/tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../shared/colors.dart';
import '../../../shared/text_styles.dart';
import '../../../shared/assets.dart';
import '../../../shared/sizes.dart';
import 'models/project_model.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  int tabIndex = 0;
  int navIndex = 1;
  TextEditingController searchController = TextEditingController();

  final List<ProjectModel> projects = [
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project1,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project2,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project3,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project4,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project1,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project2,
    ),
    ProjectModel(
      title: 'Kemampuan Merangkum Tulisan',
      language: 'BAHASA SUNDA',
      author: 'Oleh Al-Baij Samaan',
      imageAsset: Assets.project3,
    ),
  ];

  List<ProjectModel> get filteredProjects {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) return projects;
    return projects
        .where((project) => project.title.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            PortfolioTabs(
              selectedIndex: tabIndex,
              onTabChanged: (index) => setState(() => tabIndex = index),
            ),
            PortfolioSearchBar(
              controller: searchController,
              onChanged: (_) => setState(() {}),
            ),
            Expanded(
              child: _buildContent(),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFilterButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: PortfolioNavBar(
        selectedIndex: navIndex,
        onIndexChanged: (index) => setState(() => navIndex = index),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.padM,
        vertical: 12.h,
      ),
      child: Row(
        children: [
          Text('Portfolio', style: AppTextStyles.appBarTitle),
          const Spacer(),
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: AppSizes.iconM,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.notifications_outlined,
              size: AppSizes.iconM,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (tabIndex == 0) {
      return ListView.builder(
        padding: EdgeInsets.only(top: 8.h, bottom: 80.h),
        itemCount: filteredProjects.length,
        itemBuilder: (context, index) => ProjectCard(
          project: filteredProjects[index],
        ),
      );
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64.sp,
              color: AppColors.unselectedTab.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'No items available',
              style: AppTextStyles.cardSubtitle,
            ),
          ],
        ),
      );
    }
  }

  Widget _buildFilterButton() {
    return Container(
      height: AppSizes.filterButtonHeight,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Filter clicked'),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: AppSizes.elevation,
          shadowColor: AppColors.primary.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.brXL),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
        ),
        icon: Icon(
          Icons.filter_list,
          color: AppColors.white,
          size: 20.sp,
        ),
        label: Text(
          'Filter',
          style: TextStyle(
            fontFamily: 'NunitoSans',
            fontSize: AppSizes.fontS,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

