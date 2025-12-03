import 'package:flutter/material.dart';
import '../../../core/managers/colors_manager/colors_manager.dart';
import '../../../core/managers/fonts_manager/font_size_manager.dart';
import '../../../core/managers/fonts_manager/font_weight_manager.dart';
import '../../../core/managers/sizes_manager/padding_manager.dart';
import '../../../core/managers/sizes_manager/application_sizes.dart';


class BottomNavigatorBar extends StatefulWidget {
   String text;
   String navigatTo;
   BottomNavigatorBar({super.key, required this.text,required this.navigatTo});

  @override
  State<BottomNavigatorBar> createState() => _BottomNavigatorBarState();
}

class _BottomNavigatorBarState extends State<BottomNavigatorBar> {
  @override
  Widget build(BuildContext context) =>
      Positioned(
        bottom: PaddingManager.L,
        width: application_sizes.bottomNavigationBarWidth(context),
        // button
        child: GestureDetector(
          onTap: (){
            print('isClicked');
            Navigator.pushNamed(context,widget.navigatTo);
          },
          child:Container(
            margin: EdgeInsets.symmetric(horizontal:PaddingManager.M),
            decoration: BoxDecoration(
              color: ColorsManager.red,
              borderRadius: BorderRadius.circular(30),
            ),
            height:application_sizes.bottomNavigationBarHeight(context),
            child: Row(
              children: [
                Expanded(
                  // text
                  child: Padding(
                    padding:  EdgeInsets.all(PaddingManager.S),
                    child: Text(widget.text,style: TextStyle(fontSize: FontSizeManager.S,fontWeight: FontWeightManager.M,color: ColorsManager.white)),
                  ),
                ),
                // arrow icon
                Padding(
                  padding: EdgeInsets.all(PaddingManager.S),
                  child: Icon(Icons.arrow_forward,color: ColorsManager.white,size: FontSizeManager.M,),
                ),
              ],
            ),
          ),
        ),
      );
}
