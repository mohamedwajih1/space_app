import 'package:flutter/material.dart';
import '../../../core/managers/images_manager/images_2d_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';


class LoginScreenPlanet extends StatelessWidget {
  const LoginScreenPlanet({super.key});



  @override
  Widget build(BuildContext context) =>
      Positioned(
          right: application_sizes.loginScreenPlanetPadding(context),
              width:application_sizes.loginScreenPlanetSize(context),
              height: application_sizes.loginScreenPlanetSize(context),
           child: Image.asset(Images2dManager.homeScreenPlanet,)
      );
}
