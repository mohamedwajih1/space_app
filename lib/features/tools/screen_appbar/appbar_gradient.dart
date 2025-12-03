import 'package:flutter/cupertino.dart';

import '../../../core/managers/colors_manager/colors_manager.dart';


class AppbarGradient extends StatelessWidget {
  const AppbarGradient({super.key});


  @override
  Widget build(BuildContext context) =>
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ColorsManager.black.withOpacity(.1),
              ColorsManager.black,
            ],
          ),
        ),
      );
}
