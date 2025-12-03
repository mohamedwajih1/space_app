import 'package:flutter/material.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';
import '../../../core/managers/sizes_manager/padding_manager.dart';

class HomeScreenSubtitle extends StatelessWidget {
  const HomeScreenSubtitle({super.key});

  @override
  Widget build(BuildContext context) =>
      Padding(
        padding: EdgeInsets.only(
          left: PaddingManager.M,
          top: application_sizes.homeScreenSubTitlePadding(context),
        ),
        child: Text(
          "Which planet\nwould you like to explore?",
          style: TextStyle(
            color: ColorsManager.white,
            fontSize: FontSizeManager.M,
            fontWeight: FontWeightManager.M,
          ),
        ),
      );
}
