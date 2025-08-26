import 'dart:core';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsup_clone/framework/Models/chat_list.dart';

import '../../framework/Models/ChatModel.dart';
import '../../framework/Models/singleton_design_pattern.dart';
import '../../framework/Thems/colors.dart';
import '../../framework/list_of_chat/listOfChat.dart';

class ChatScreenM extends StatefulWidget {
  ChatModel chatModel;
  final String url;
  ChatScreenM({super.key, required this.chatModel, required this.url});

  @override
  State<ChatScreenM> createState() => _ChatScreenMState();
}

class _ChatScreenMState extends State<ChatScreenM> {
  AppLightColors appColors = AppLightColors();
  ChatList chatListobj = ChatList();
  bool isTyped = false;
  TextEditingController messageController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    makeInstence();
  }

  Future<void> makeInstence() async {
    print("in makeInstence()");
    SharedPreferences? sharedPreferences = await SharedPreference().getSingleInstance();

    List<String>? chatListtemp = sharedPreferences?.getStringList(
      "${widget.chatModel.name}chatList",
    );
    List<String>? setToListtemp = sharedPreferences?.getStringList(
      "${widget.chatModel.name}setToList",
    );
    List<String>? timeListtemp = sharedPreferences?.getStringList(
      "${widget.chatModel.name}timeList",
    );
    chatListobj.chatList.clear();
    for (int i = 0; i < chatListtemp!.length; i++) {
      chatListobj.chatList.add(
        ChatListModel(
          isSent: setToListtemp![i] == true.toString(),
          chat: chatListtemp[i],
          time: timeListtemp![i],
        ),
      );
    }
    setState(() {

    });
  }

  Future<void> convertIntoList() async {
    print("in convertIntoList()");
    SharedPreferences? sharedPreferences = await SharedPreference().getSingleInstance();
    List<String> chatList = [];
    List<String> setToList = [];
    List<String> timeList = [];

    for (int i = 0; i < chatListobj.chatList.length; i++) {
      chatList.add(chatListobj.chatList[i].chat);
      setToList.add(chatListobj.chatList[i].isSent.toString());
      timeList.add(chatListobj.chatList[i].time.toString());
    }

    await sharedPreferences?.setStringList(
      "${widget.chatModel.name}chatList",
      chatList,
    );
    await sharedPreferences?.setStringList(
      "${widget.chatModel.name}setToList",
      setToList,
    );
    await sharedPreferences?.setStringList(
      "${widget.chatModel.name}timeList",
      timeList,
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        convertIntoList();
        return true;
      },
      child: Scaffold(
        backgroundColor: appColors.white,
        appBar: AppBar(
          leadingWidth: 30,
          useDefaultSemanticsOrder: false,
          excludeHeaderSemantics: true,
          backgroundColor: Colors.transparent,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(backgroundImage: NetworkImage(widget.url)),
              SizedBox(width: 6),
              Text(widget.chatModel.name, style: TextStyle(fontSize: 18)),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.videocam_outlined)),
            SizedBox(width: 3),
            IconButton(onPressed: () {}, icon: Icon(Icons.call)),
            SizedBox(width: 3),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),
        body: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/image.png"),
              fit: BoxFit.fill,
            ),
          ),

          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height*8.2/10,
                  child: ListView.separated(
                    itemCount: chatListobj.chatList.length,
                    shrinkWrap: true,
                    padding: EdgeInsetsGeometry.all(7),
                    itemBuilder: (context, index) {
                      return Align(
                        alignment: chatListobj.chatList[index].isSent
                            ? Alignment.topLeft
                            : Alignment.topRight,
                        child:  Container(
                          padding: EdgeInsetsGeometry.all(7),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: chatListobj.chatList[index].isSent
                                ? appColors.greay100
                                : appColors.green,
                          ),
                          constraints: BoxConstraints(
                            maxWidth: 300,
                          ),
                          child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chatListobj.chatList[index].chat,
                                  style: TextStyle(fontSize: 18),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          "7:10",
                                          style: TextStyle(color: appColors.greay700),
                                        ),
                                      ],
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,

                                      children: [
                                        chatListobj.chatList[index].isSent
                                            ? Container()
                                            : Icon(
                                                Icons.done_all,
                                                color: !widget.chatModel.isVisited
                                                    ? Colors.blue
                                                    : Colors.white,
                                              ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                        ),

                      );
                    }, separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(height: 4,);
                  },
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      onChanged: (val) {
                        if (val != "") {
                          setState(() {
                            isTyped = true;
                          });
                        } else {
                          setState(() {
                            isTyped = false;
                          });
                        }
                      },
                      controller: messageController,
                      maxLines: 3,
                      minLines: 1,
                      decoration: InputDecoration(

                        filled: true,
                        fillColor: appColors.white,
                        // prefixIcon: SvgPicture.asset("assets/Icons/icon1.svg"),
                        constraints: BoxConstraints(minWidth: 200, maxWidth: 300),
                        hintText: "Message",
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [Icon(Icons.camera_alt_outlined)],
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.green[800],
                      child: isTyped
                          ? IconButton(
                              onPressed: () {
                                setState(() {
                                  chatModelList.remove(widget.chatModel);
                                  chatModelList.insert(0, widget.chatModel);
                                  chatListobj.chatList.add(
                                    ChatListModel(
                                      isSent: false,
                                      chat: messageController.text,
                                      time: DateTime.timestamp().toString(),
                                    ),
                                  );
                                  messageController.clear();
                                });
                              },
                              icon: Icon(Icons.send, color: appColors.white),
                            )
                          : Icon(Icons.mic, color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
