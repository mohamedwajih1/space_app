import 'package:flutter/material.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';


class LoginScreenText extends StatelessWidget {
  const LoginScreenText({super.key});


  @override
  Widget build(BuildContext context)=>
      Positioned(
          top: application_sizes.loginScreenTextHeight(context),
          left: application_sizes.loginScreenTextWidth(context),
          child:
          Text("Explore\nThe\nUniverse ",style: TextStyle(fontSize: FontSizeManager.L,fontWeight: FontWeightManager.L,color: ColorsManager.white))
      );
}