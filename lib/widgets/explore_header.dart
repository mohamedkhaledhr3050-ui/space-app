import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_images.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';

class ExploreHeader extends StatelessWidget {
  const ExploreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          AppImages.bg2,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.black.withValues(alpha: 0.6),
                  AppColors.black,
                ],
              ),
            ),
          ),
        ),
        SafeArea(
          child: Center(
            child: Text(
              AppStrings.explore,
              style: AppStyles.semiBold20White,
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: Text(AppStrings.homeTitle, style: AppStyles.bold24White),
        ),
      ],
    );
  }
}
