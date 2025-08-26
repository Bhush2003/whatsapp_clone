import 'package:flutter/material.dart';

import '../../Thems/colors.dart';

Widget bottomNavigationItemWidget({required int index,required Widget icon,required int pageIndex}){
  AppLightColors appColors=AppLightColors();
  return Container(
    height: 30,
    width: 50,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: pageIndex==index? appColors.darkGreen:null,
    ),
    child: icon,
  );
}