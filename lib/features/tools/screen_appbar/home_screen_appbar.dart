import 'package:flutter/material.dart';

import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/images_manager/images_2d_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';
import 'appbar_gradient.dart';



class HomeScreenAppbar extends StatelessWidget {
  const HomeScreenAppbar({super.key});


  @override
  Widget build(BuildContext context)=>
      SizedBox(
          width: double.infinity,
          height: application_sizes.homeScreenAppbarHeight(context),
          child:Stack(
              children: [
                //AppBar planet Image (Half Earth)
                Container(
                  alignment: Alignment.center,
                  child: Image.asset(
                    Images2dManager.appbarPlanet,
                    width: double.infinity,
                    height: application_sizes.homeScreenAppbarHeight(context),
                    fit: BoxFit.cover,
                  ),
                ),
                // Gradient
                AppbarGradient(),
                // Explore Text
                Padding(
                  padding: EdgeInsets.only(top:application_sizes.homeScreenTitleTopPadding(context),left: application_sizes.homeScreenTitleLeftPadding(context)),
                  child: Text("Explore",style: TextStyle(color: ColorsManager.white, fontSize: FontSizeManager.M,fontWeight: FontWeightManager.M)),
                ),
              ]
          )
      );
}
