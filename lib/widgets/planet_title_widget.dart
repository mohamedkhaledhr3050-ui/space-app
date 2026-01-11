import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_images.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';

class PlanetTitleWidget extends StatelessWidget implements PreferredSizeWidget {
  String name, title;

  PlanetTitleWidget({super.key, required this.name, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppImages.bg2, width: double.infinity, fit: BoxFit.cover),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(name, style: AppStyles.bold24White),
            ],
          ),
        ),
        SafeArea(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.red,
              shape: CircleBorder(),
              iconSize: 22,
            ),
            child: Icon(Icons.arrow_back, color: AppColors.white),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: Text(title, style: AppStyles.bold24White),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity, 144);
}
