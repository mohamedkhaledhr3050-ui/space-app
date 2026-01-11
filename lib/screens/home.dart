import 'package:flutter/material.dart';
import 'package:space_app/core/app_colors.dart';
import 'package:space_app/core/app_images.dart';
import 'package:space_app/core/app_routes.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/data_class/planet.dart';
import 'package:space_app/widgets/explore_header.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index = 0;

  PageController pageController = PageController(initialPage: 0);

  void _listenToPageChange() {
    if (pageController.page! % 1 == 0) {
      index = pageController.page!.toInt() % 9;
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    pageController.addListener(_listenToPageChange);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExploreHeader(),
          Expanded(
            child: PageView.builder(
              controller: pageController,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Image.asset(Planet.planets[index % 9].image),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (pageController.page!.toInt() == 0) {
                      return;
                    } else {
                      pageController.animateToPage(
                        pageController.page!.toInt() - 1,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInSine,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    shape: CircleBorder(),
                    iconSize: 22,
                  ),
                  child: Icon(Icons.arrow_back, color: AppColors.white),
                ),
                Text(Planet.planets[index].name, style: AppStyles.bold24White),
                ElevatedButton(
                  onPressed: () {
                    pageController.animateToPage(
                      pageController.page!.toInt() + 1,
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInSine,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    shape: CircleBorder(),
                    iconSize: 22,
                  ),
                  child: Icon(Icons.arrow_forward, color: AppColors.white),
                ),
              ],
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                  padding: EdgeInsets.all(14)
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.detailsRoute, arguments: Planet.planets[index]);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${AppStrings.explore} ${Planet.planets[index].name}",
                      style: AppStyles.semiBold20White,
                    ),
                    Icon(Icons.arrow_forward , color: AppColors.white, size: 22,)
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
