import 'package:flutter/material.dart';
import 'package:space_app/core/managers/images_manager/images_2d_manager.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/padding_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';
import 'appbar_gradient.dart';


class DescriptionScreenAppbar extends StatelessWidget {
  String planetName;
  String planetTitle;
  String returnTo;
  DescriptionScreenAppbar({super.key, required this.planetName,required this.planetTitle,required this.returnTo});
  @override
  Widget build(BuildContext context)=>
      SizedBox(
          width: double.infinity,
          height: application_sizes.descriptionScreenAppBarHeight(context),
          child:Stack(
              children: [
                //AppBar planet Image (Half Earth)
                Container(
                  alignment: Alignment.center,
                  child: Image.asset(
                    Images2dManager.appbarPlanet,
                    width: double.infinity,
                    height: application_sizes.descriptionScreenAppBarHeight(context),
                    fit: BoxFit.cover,
                  ),
                ),
                //Gradient
                AppbarGradient(),
                //Planet Name + leading arrow
                Padding(
                  padding: EdgeInsets.only(bottom: PaddingManager.L),
                  child: Row(
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(top: PaddingManager.Xl,left: PaddingManager.S),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: CircleBorder(),
                            padding: EdgeInsets.all(0),
                            elevation: 0,
                            backgroundColor: ColorsManager.red,
                          ),
                          onPressed: (){

                          },
                          child: IconButton(
                            onPressed: (){
                              Navigator.pushNamed(context,returnTo);
                            },
                            icon: Icon(
                            Icons.arrow_back,color: Colors.white,size: FontSizeManager.M,),)
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding:EdgeInsets.only(top: PaddingManager.Xl,left: PaddingManager.S),
                        child: Text(planetName,style: TextStyle(color: ColorsManager.white, fontSize: FontSizeManager.M,fontWeight: FontWeightManager.M)),
                      ),
                      Spacer(flex: 2,),
                    ]
                  ),
                ),
                // Planet title
                Padding(
                  padding:  EdgeInsets.only(left: PaddingManager.S,top: application_sizes.planetTitlePadding(context)),
                  child: Text(planetTitle,style: TextStyle(color: ColorsManager.white, fontSize: FontSizeManager.M,fontWeight: FontWeightManager.M)),
                ),
              ]
          )
      );
}
