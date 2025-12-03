import 'package:flutter/material.dart';
import 'package:space_app/features/screens/home_screen/home_screen.dart';
import '../../../features/screens/description_screen/description_screen.dart';
import '../../../features/screens/login_screen/login_screen.dart';

abstract class RoutesManager{
  static const String loginScreen = 'LoginScreen';
  static const String homeScreen = 'HomeScreen';
  static const String descriptionScreen = 'DescriptionScreen';

  static Map<String, WidgetBuilder> routes = {
    loginScreen: (context) => LoginScreen(),
    homeScreen: (context) => HomeScreen(),
    descriptionScreen: (context) => DescriptionScreen(),

  };
}