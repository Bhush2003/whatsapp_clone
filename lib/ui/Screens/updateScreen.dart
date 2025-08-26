import 'package:flutter/material.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';
import 'package:whatsup_clone/framework/Models/ChatModel.dart';
import 'package:whatsup_clone/ui/Screens/statusScreen.dart';


import '../../framework/Thems/colors.dart';
import '../../framework/Thems/textStyleApp.dart';
import '../../framework/list_of_chat/listOfChat.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  AppLightColors appColors = AppLightColors();
  TextStyleApp textStyle = TextStyleApp();

  List<ChatModel> StatusList = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    for(int i=0;i<chatModelList.length;i++){
      if(chatModelList[i].isStatus){
        StatusList.add(chatModelList[i]);
      }
    }
    StatusList.sort((a,b){
      if(a.isVisited==true){
        return 0;
      }else{
        return 1;
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 5, right: 5),
        child: ListView(
          padding: EdgeInsetsGeometry.all(10),
          children: [
            StickyHeader(
              header: Text("Status", style: textStyle.textStyleSticky()),
              content: SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: StatusList.length,
                  itemBuilder: (context, index) {

                    return index == 0
                        ? Container(
                            height: 150,
                            width: 83,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: BoxBorder.all(color: appColors.greay100!),
                              color: appColors.white,
                            ),
                            child: Column(
                              children: [
                                SizedBox(height: 45),
                                Container(
                                  height: 44,
                                  width: 44,
                                  alignment: Alignment.bottomRight,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSS1L6EO7Ag3VbjA1XSruJe3I6Bef18uf_kGDxpS1UlOF0E_zzR0vcvpPc&s",
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Container(
                                    height: 13,
                                    width: 13,
                                    padding: const EdgeInsets.only(
                                      bottom: .5,
                                      right: .5,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: appColors.white,
                                    ),
                                    child: Icon(
                                      Icons.add_circle,
                                      color: appColors.green,
                                      size: 12,
                                    ),
                                  ),
                                ),
                                Spacer(),
                                Text("My Status"),
                              ],
                            ),
                          )
                        : GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => StatusScreen(
                                    chatModel: StatusList[index],
                                  ),
                                ),
                              ).then((val) {
                                setState(() {
                                  StatusList[index].isNotViewed = false;
                                  ChatModel temp=StatusList.removeAt(index);
                                  StatusList.add(temp);
                                });

                              });
                            },
                            child: Container(
                              height: 150,
                              width: 83,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: NetworkImage(StatusList[index].url),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 30,
                                      width: 30,
                                      alignment: Alignment.center,
                                      padding: EdgeInsetsGeometry.all(2),
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        border: BoxBorder.all(
                                          color: StatusList[index].isNotViewed?appColors.green:appColors.greay100!,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          StatusList[index].profileUrl,
                                        ),
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      StatusList[index].name,
                                      style: textStyle.textStyleStatus(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                  },
                  separatorBuilder: (context, _) {
                    return SizedBox(width: 10);
                  },
                ),
              ),
            ),
            StickyHeader(
              header: Row(
                children: [
                  Text("Channels", style: textStyle.textStyleSticky()),
                  Spacer(),
                  Chip(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(20),
                        right: Radius.circular(20),
                      ),
                    ),
                    label: Text("Explore"),
                  ),
                ],
              ),
              content: Expanded(
                child: ListView.builder(
                  itemCount: 20,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsetsGeometry.all(0),
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                          "https://picsum.photos/200/300?random=$index",
                        ),
                      ),
                      title: Text(
                        "Channels $index",
                        style: textStyle.textStyletitle(),
                      ),
                      subtitle: Text(
                        "sub data $index",
                        style: textStyle.textStyleSubtitle(),
                      ),
                      trailing: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("yesterday"),
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: appColors.green,
                            child: Text(
                              "$index",
                              style: textStyle.textStyleTriling(),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: appColors.darkGreen,
        child: Icon(Icons.linked_camera, color: appColors.white),
      ),
    );
  }
}
