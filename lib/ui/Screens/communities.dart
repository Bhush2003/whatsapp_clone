import 'package:flutter/material.dart';

import '../../framework/Thems/colors.dart';
import '../../framework/Thems/textStyleApp.dart';

class Communities extends StatefulWidget {
  const Communities({super.key});

  @override
  State<Communities> createState() => _CommunitiesState();
}

class _CommunitiesState extends State<Communities> {
  AppLightColors appColors=AppLightColors();
  TextStyleApp textStyle=TextStyleApp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset("assets/community.png"),
          SizedBox(
            height: 10,
          ),
          Text(
            "Stay connected with a community",
            style:textStyle.textStyleCommunity(),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "Communities bring members together in\ntopic-based groups, and make it easy to get\nadmin announcements. Any community you're added to will\nappear here.",
            style: textStyle.textStyleSubtitle(),
            maxLines: 4,
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: appColors.darkGreen),
              child: Text(
                "Start your community",
                style: textStyle.textStyletitle(),
              ),
            ),
          ),
          SizedBox(
            height: 60,
          ),
          Text(
            "Tap on the Chats tab to create a new community.",
            style: textStyle.textStyleCommunityshort()
          ),
        ],
      ),
    );
  }
}
