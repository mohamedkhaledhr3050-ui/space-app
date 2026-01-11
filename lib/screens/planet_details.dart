import 'package:flutter/material.dart';
import 'package:space_app/core/app_strings.dart';
import 'package:space_app/core/app_styles.dart';
import 'package:space_app/data_class/planet.dart';
import 'package:space_app/widgets/explore_header.dart';
import 'package:space_app/widgets/planet_title_widget.dart';

class PlanetDetails extends StatelessWidget {
  Planet? planet;

  @override
  Widget build(BuildContext context) {
    planet = ModalRoute.of(context)!.settings.arguments as Planet;
    return Scaffold(
      appBar: PlanetTitleWidget(name: planet!.name, title: planet!.title),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Image.asset(planet!.image),
            SizedBox(height: 20,),
            Text("About" , style: AppStyles.bold24White),
            SizedBox(height: 10,),
            Text(planet!.about , style: AppStyles.light16White)
          ],
        ),
      ),
    );
  }
}
