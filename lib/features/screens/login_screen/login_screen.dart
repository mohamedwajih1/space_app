import 'package:flutter/material.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/routes_manager/routes_manager.dart';
import '../../tools/navigator_bars/bottom_navigator_bar.dart';
import 'login_screen_planet.dart';
import 'login_screen_text.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});



  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {



  @override
  Widget build(BuildContext context) =>
      Scaffold(
        backgroundColor: ColorsManager.black,
        body: Stack(
          children: [
            // background planet
           LoginScreenPlanet(),
            // mid text
            LoginScreenText(),
            // bottom navigator bar
            BottomNavigatorBar(text: 'Explore', navigatTo: RoutesManager.homeScreen),
          ]
        )
      );
}
