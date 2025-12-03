import 'package:flutter/material.dart';
import 'package:space_app/features/screens/home_screen/home_screen.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/padding_manager.dart';
import '../../../core/managers/planets_managers/planets_managers.dart';
import '../../../core/managers/routes_manager/routes_manager.dart';
import '../../tools/screen_appbar/description_screen_appbar.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

class DescriptionScreen extends StatefulWidget {
  const DescriptionScreen({super.key});

  @override
  State<DescriptionScreen> createState() => _DescriptionScreenState();
}

class _DescriptionScreenState extends State<DescriptionScreen> {
  List<Planet> myPlanets = Planet.planets;
  final Flutter3DController _controller = Flutter3DController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Column(
        children: [
          Stack(
            children: [
              // top appbar
              DescriptionScreenAppbar(
                planetName: myPlanets[HomeScreen.currentIndex].name,
                planetTitle: myPlanets[HomeScreen.currentIndex].title,
                returnTo: RoutesManager.homeScreen,
              ),
            ],
          ),

          // the scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //3d model
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.width,
                    child:  Flutter3DViewer(
                      activeGestureInterceptor: true,
                      enableTouch: true,
                      controller: _controller,
                      src: myPlanets[HomeScreen.currentIndex].image3D,
                    )
                  ),

                  // About word
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: PaddingManager.S),
                      child: Text(
                        "About",
                        style: TextStyle(
                          color: ColorsManager.white,
                          fontSize: FontSizeManager.M,
                          fontWeight: FontWeightManager.M,
                        ),
                      ),
                    ),
                  ),

                  // About planet
                  Padding(
                    padding: EdgeInsets.only(left: PaddingManager.S),
                    child: Text(
                      myPlanets[HomeScreen.currentIndex].about,
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: FontSizeManager.S,
                        fontWeight: FontWeightManager.S,
                      ),
                    ),
                  ),

                  SizedBox(height: PaddingManager.M),

                  // scientific Information
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: PaddingManager.S),
                      child: Text(
                        myPlanets[HomeScreen.currentIndex].scientificInformation,
                        style: TextStyle(
                          color: ColorsManager.white,
                          fontSize: FontSizeManager.S,
                          fontWeight: FontWeightManager.M,
                          height: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
