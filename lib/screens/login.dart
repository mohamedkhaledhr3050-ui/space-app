import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_images.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.bg,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(AppStrings.exploreTheUniverse , style: AppStyles.bold48White,),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: (){
                    Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      padding: EdgeInsets.symmetric(vertical: 12 , horizontal: 18)
                  ),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppStrings.explore, style: AppStyles.semiBold20White,),
                      Icon(Icons.arrow_forward , size: 22, color: AppColors.white,)
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
