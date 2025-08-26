import 'package:flutter/material.dart';
import 'package:sticky_headers/sticky_headers.dart';
import '../../framework/Thems/colors.dart';
import '../../framework/Thems/textStyleApp.dart';

class CallsScreen extends StatefulWidget {
  const CallsScreen({super.key});

  @override
  State<CallsScreen> createState() => _CallsScreenState();
}

class _CallsScreenState extends State<CallsScreen> {

  TextStyleApp textStyle=TextStyleApp();
  AppLightColors appColors = AppLightColors();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 5, right: 5),
        child: ListView(
          children: [
            StickyHeader(
              header: Text("Favorites",style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),),
              content: ListTile(
                contentPadding: EdgeInsetsGeometry.zero,
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: appColors.darkGreen,
                  child: Icon(Icons.favorite, size: 18, color: appColors.white),
                ),
                title: Text("Add favourite"),
              ),
            ),
            StickyHeader(
              header: Text("Recent",style:textStyle.textStyleSticky()),
              content: ListView.builder(
                itemCount: 20,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsetsGeometry.zero,
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage("https://picsum.photos/200/300?random=$index"),
                    ),
                    title: Text("Name $index",style: textStyle.textStyletitle(),),
                    subtitle: Row(
                      children: [
                        Icon(Icons.call_made_rounded,color: appColors.darkGreen,),
                        Text("${index%30} August, 10:14 pm",style: textStyle.textStyleSubtitle(),)
                      ],
                    ),
                    trailing: Icon(Icons.call),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){},
      backgroundColor: appColors.darkGreen,
      child: Icon(Icons.add_call,color: appColors.white,),),
    );
  }
}
