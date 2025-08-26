import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsup_clone/framework/Models/ChatModel.dart';
import 'package:whatsup_clone/framework/Thems/colors.dart';

class StatusScreen extends StatefulWidget {
  final ChatModel chatModel;

  const StatusScreen({required this.chatModel});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 11), () {
      Navigator.pop(context);
    });
  }


  AppLightColors appColors = AppLightColors();
  double sliderValue = 0;
  @override
  Widget build(BuildContext context) {
    Timer(Duration(milliseconds: 98), () {
      setState(() {
        sliderValue++;
      });

    });
    return Scaffold(
      body: Container(
        padding:EdgeInsetsGeometry.only(top: 50, bottom: 50),
        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage(widget.chatModel.url),fit: BoxFit.fitWidth),
        ),
        child: Column(
          children: [
            SizedBox(height: 10,),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                thumbShape: SliderComponentShape.noThumb
              ),
              child: Slider(
                padding: EdgeInsetsGeometry.zero,
                value: sliderValue,
                onChanged: (i) {},
                activeColor: appColors.white,
                min: 0,
                max: 100,
                inactiveColor: Colors.transparent,
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                CircleAvatar(
                  backgroundImage: NetworkImage(widget.chatModel.profileUrl),
                ),
                SizedBox(width: 8,),
                Text(widget.chatModel.name),
                Spacer(),
                Icon(Icons.more_vert),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
