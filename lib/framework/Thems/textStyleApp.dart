import 'package:flutter/material.dart';

import 'colors.dart';

class TextStyleApp {
  AppLightColors appColors=AppLightColors();
  TextStyle textStyletitle() {
    return TextStyle(color: appColors.black,fontSize: 18, fontWeight: FontWeight.w600);
  }

  TextStyle textStyleSubtitle() {
    return TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
  }
  TextStyle selectedLabelStyle() {
    return TextStyle(
      color: appColors.black,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle textStylehint() {
    return TextStyle(fontSize: 17, color: appColors.greay700);
  }

  TextStyle textStyleChip() {
    return TextStyle(

      fontSize: 14,
      fontWeight: FontWeight.w500,
    );
  }

  TextStyle textStyleSticky() {
    return TextStyle(fontSize: 22, fontWeight: FontWeight.w600);
  }

  TextStyle textStyleStatus(){
    return TextStyle(
      fontSize: 8,
      color: Colors.white,
    );
  }

  TextStyle textStyleTriling(){
    return TextStyle(
      fontSize: 12,
      color: appColors.white,
    );
  }

  TextStyle textStyleCommunity(){
    return TextStyle(fontSize: 20, fontWeight: FontWeight.w600);
  }

  TextStyle textStyleCommunityshort(){
    return TextStyle(
      fontSize: 12,
      color: Colors.grey,
    );
  }
}
