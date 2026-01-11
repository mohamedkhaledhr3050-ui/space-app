import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/screens/home.dart';
import 'package:space_app/screens/login.dart';
import 'package:space_app/screens/planet_details.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.black,
      ),

      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginRoute,
      routes: {
        AppRoutes.loginRoute: (context)=> Login(),
        AppRoutes.homeRoute: (context)=> Home(),
        AppRoutes.detailsRoute: (context)=> PlanetDetails(),
      },
    );
  }
}
