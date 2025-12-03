import 'package:flutter/material.dart';

abstract class application_sizes{
  //login Screen Sizes
  static double loginScreenPlanetSize(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static double loginScreenPlanetPadding(BuildContext context) =>
      MediaQuery.of(context).size.width*.05;

  static double loginScreenTextHeight(BuildContext context) =>
      MediaQuery.of(context).size.height*.4;

  static double loginScreenTextWidth(BuildContext context) =>
      MediaQuery.of(context).size.width*.03;
  //=================================================================

  // bottom Navigation Bar Sizes
  static double bottomNavigationBarHeight(BuildContext context) =>
      MediaQuery.of(context).size.height*.065;

  static double bottomNavigationBarWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
 //=================================================================

  //homeScreenAppbar Sizes
  static double homeScreenAppbarHeight(BuildContext context) =>
      MediaQuery.of(context).size.height*.3;
//=================================================================

  //descriptionScreenAppBar Sizes
  static double descriptionScreenAppBarHeight(BuildContext context) =>
      MediaQuery.of(context).size.height*.2;
//=================================================================

  //homeScreenTitle Sizes
  static double homeScreenTitleTopPadding(BuildContext context) =>
      MediaQuery.of(context).size.height*.06;

  static double homeScreenTitleLeftPadding(BuildContext context) =>
      MediaQuery.of(context).size.height*.18;
  //=================================================================

  //planetsNavigatorBar Sizes
  static double planetsNavigatorBarHeight(BuildContext context) =>
      MediaQuery.of(context).size.height*.1;

  static double planetsNavigatorBarMargin(BuildContext context) =>
      MediaQuery.of(context).size.height*.75;
 //=================================================================

  // homeScreenSubTitle
  static double homeScreenSubTitlePadding(BuildContext context) =>
      MediaQuery.of(context).size.height*.2;
//=================================================================

  //planetTitlePadding
  static double planetTitlePadding(BuildContext context) =>
      MediaQuery.of(context).size.height*.15;
//=================================================================

// DescriptionScreenColum padding
  static double DescriptionScreenColumPadding(BuildContext context) =>
      MediaQuery.of(context).size.height*.2;

}