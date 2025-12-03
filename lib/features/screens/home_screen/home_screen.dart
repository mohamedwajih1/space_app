import 'package:flutter/material.dart';
import 'package:space_app/core/managers/routes_manager/routes_manager.dart';
import 'package:space_app/features/tools/screen_appbar/home_screen_appbar.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/padding_manager.dart';
import '../../../core/managers/planets_managers/planets_managers.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';
import '../../tools/navigator_bars/bottom_navigator_bar.dart';
import 'home_screen_subtitle.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
  static int currentIndex = 0;

  const HomeScreen({super.key});
}

class _HomeScreenState extends State<HomeScreen> {
  List<Planet> myPlanets = Planet.planets;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage:HomeScreen.currentIndex);
  }

  void previousPlanet() {
    if (HomeScreen.currentIndex > 0) {
      _pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void nextPlanet() {
    if (HomeScreen.currentIndex < myPlanets.length - 1) {
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Stack(
        // i did almost the whole code here to be easer because of pageController and so on..
        children: [
          // appbar
          HomeScreenAppbar(),
          // PageView for planets
          PageView.builder(
            controller: _pageController,
            itemCount: myPlanets.length,
            onPageChanged: (index) {
              setState(() {
                HomeScreen.currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Center(
                child: Image.asset(myPlanets[index].image2D),
              );
            },
          ),

          // Subtitle
          HomeScreenSubtitle(),

          // planets Navigator Bar
          Container(
            margin: EdgeInsets.only(top: application_sizes.planetsNavigatorBarMargin(context)),
            width: double.infinity,
            height: application_sizes.planetsNavigatorBarHeight(context),
            child: Row(
              children: [
                // Arrow Back
                Padding(
                  padding: EdgeInsets.all(PaddingManager.Xs),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(PaddingManager.S),
                      elevation: 0,
                      backgroundColor: ColorsManager.red,
                    ),
                    onPressed: previousPlanet,
                    child: Icon(Icons.arrow_back, color: Colors.white, size: FontSizeManager.M),
                  ),
                ),
                Spacer(),
                // Planet Name
                Text(
                  myPlanets[HomeScreen.currentIndex].name,
                  style: TextStyle(
                    color: ColorsManager.white,
                    fontSize: FontSizeManager.M,
                    fontWeight: FontWeightManager.M,
                  ),
                ),
                Spacer(),
                // Arrow Forward
                Padding(
                  padding: EdgeInsets.all(PaddingManager.Xs),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(PaddingManager.S),
                      elevation: 0,
                      backgroundColor: ColorsManager.red,
                    ),
                    onPressed: nextPlanet,
                    child: Icon(Icons.arrow_forward, color: ColorsManager.white, size: FontSizeManager.M),
                  ),
                ),
              ],
            ),
          ),
          // Bottom Navigator Bar
          BottomNavigatorBar(
            text:
            "Explore ${myPlanets[HomeScreen.currentIndex].name}",
            navigatTo: RoutesManager.descriptionScreen,
          ),
        ],
      ),
    );
  }
}
