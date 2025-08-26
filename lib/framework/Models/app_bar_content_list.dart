import 'package:flutter/material.dart';

import '../Thems/colors.dart';

class AppBarContentList {
  static final List appBarContentList = [
    {
      "title": Text(
        "WhatsApp",
        style: TextStyle(
          fontSize: 24,
          color: AppLightColors().green,
          fontFamily: 'roboto',
          fontWeight: FontWeight.w900,
        ),
      ),
      "actions": const [
        Icon(Icons.qr_code_scanner, size: 25),
        SizedBox(width: 19),
        Icon(Icons.camera_alt_outlined, size: 25),
        SizedBox(width: 19),
        Icon(Icons.more_vert, size: 25),
      ],
    },
    {
      "title": Text(
        "Updates",
        style: TextStyle(
          fontSize: 24,
          color: Colors.black,
          fontFamily: 'roboto',
          fontWeight: FontWeight.w900,
        ),
      ),
      "actions": [
        Icon(Icons.qr_code_scanner, size: 25),
        SizedBox(width: 19),
        Icon(Icons.search, size: 25),
        SizedBox(width: 19),
        Icon(Icons.more_vert, size: 25),
      ],
    },
    {
      "title": Text(
        "Communities",
        style: TextStyle(
          fontSize: 24,
          color: Colors.black,
          fontFamily: 'roboto',
          fontWeight: FontWeight.w900,
        ),
      ),
      "actions": [
        Icon(Icons.qr_code_scanner, size: 25),
        SizedBox(width: 19),
        Icon(Icons.more_vert, size: 25),
      ],
    },
    {
      "title": Text(
        "Calls",
        style: TextStyle(
          fontSize: 24,
          color: Colors.black,
          fontFamily: 'roboto',
          fontWeight: FontWeight.w900,
        ),
      ),
      "actions": [
        Icon(Icons.qr_code_scanner, size: 25),
        SizedBox(width: 19),
        Icon(Icons.search, size: 25),
        SizedBox(width: 19),
        Icon(Icons.more_vert, size: 25),
      ],
    },
  ];
}
