import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// import '../../framework/ListOfChat/listOfChat.dart';
import '../../framework/Models/ChatModel.dart';
import '../../framework/Models/chips.dart';
import '../../framework/Thems/colors.dart';
import '../../framework/Thems/textStyleApp.dart';
import '../../framework/list_of_chat/listOfChat.dart';
import 'chatScreen.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  TextEditingController alertChip = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController imageUrl = TextEditingController();
  AppLightColors appColors = AppLightColors();
  Random random = Random();
  TextStyleApp textStyle = TextStyleApp();
  bool checkBox = false;

  void _addingChipAllScreen(int x) {
    for (int i = 0; i < chatModelList.length; i++) {
      chatModelList[i].chipGroup.insert(x, false);
    }
  }

  void _addChipsDialogBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          actions: [
            TextButton(
              onPressed: () {
                if (alertChip.text != "") {
                  setState(() {
                    if (!ModelChips.modelChipsList.contains(alertChip.text)) {
                      ModelChips.modelChipsList.insert(
                        ModelChips.modelChipsList.length - 1,
                        alertChip.text,
                      );
                      _addingChipAllScreen(
                        ModelChips.modelChipsList.length - 1,
                      );
                    }
                  });
                }
                Navigator.pop(context);
              },
              child: Text("Yes"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("No"),
            ),
          ],
          content: TextField(
            controller: alertChip,
            decoration: InputDecoration(
              hintText: "Example: Work, Friends",
              border: OutlineInputBorder(),
            ),
          ),
        );
      },
    );
  }

  void _addChatDialogBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          actions: [
            TextButton(
              onPressed: () {
                if (nameController.text != "" && imageUrl.text != "") {
                  setState(() {
                    chatModelList.add(
                      ChatModel(
                        name: nameController.text,
                        message: "",
                        isGroup: false,
                      ),
                    );
                  });
                }
                Navigator.pop(context);
              },
              child: Text("Yes"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("No"),
            ),
          ],
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: imageUrl,
                decoration: InputDecoration(
                  hintText: "Image network url",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  ScrollController controller = ScrollController();
  String _selectedChip = "all";
  int _selectedChipIndex = 0;
  final int _itemCount = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsetsGeometry.all(10),
        children: [
          TextFormField(
            decoration: InputDecoration(
              filled: true,
              fillColor: appColors.greay100,
              hintText: "Ask Meta AI or Search",
              hintStyle: textStyle.textStylehint(),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 18),
                child: Icon(Icons.search),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 35,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: ModelChips.modelChipsList.length,
              itemBuilder: (BuildContext context, int index) {
                return ChoiceChip(
                  showCheckmark: false,
                  avatar: null,
                  onSelected: (str) {
                    if (index == ModelChips.modelChipsList.length - 1) {
                      _addChipsDialogBox(context);
                    } else {
                      setState(() {
                        _selectedChipIndex = index;
                        _selectedChip = ModelChips.modelChipsList[index];
                      });
                    }
                  },
                  selectedColor: appColors.green,
                  backgroundColor: appColors.white,
                  disabledColor: appColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(20),
                      right: Radius.circular(20),
                    ),
                  ),
                  label: Text(
                    ModelChips.modelChipsList[index],
                    style: textStyle.textStyleChip(),
                  ),
                  selected: _selectedChip == ModelChips.modelChipsList[index],
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(width: 5);
              },
            ),
          ),
          SizedBox(height: 10),
          ListView.builder(
            controller: controller,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: chatModelList.length,
            itemBuilder: (BuildContext context, int index) {
              ChatModel chatModel = chatModelList[index];
              chatModelList[index].chipGroup[0] = true;
              chatModelList[index].chipGroup[1] = chatModel.isVisited;

              chatModelList[index].profileUrl =
                  "https://picsum.photos/200/300?random=${index + 20}";
              if (index % 2 == 0) {
                chatModelList[index].isStatus = true;
                chatModelList[index].url =
                    "https://picsum.photos/200/300?random=${index + 40}";
              }
              if (chatModelList[index].chipGroup[_selectedChipIndex]) {
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreenM(
                          chatModel: chatModel,
                          url: "https://picsum.photos/200/300?random=$index",
                        ),
                      ),
                    ).then((str) {
                      setState(() {
                        chatModelList[index].isVisited = false;
                      });
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 10,
                  leading: CircleAvatar(
                    backgroundColor: appColors.greay100,
                    radius: 25,
                    backgroundImage: !chatModel.isGroup
                        ? CachedNetworkImageProvider(
                            "https://picsum.photos/200/300?random=${index + 1}", // Replace with your image URL
                          )
                        : null,
                    child: chatModel.isGroup
                        ? Icon(
                            Icons.supervisor_account,
                            color: appColors.darkGreen,
                          )
                        : null,
                  ),
                  title: Text(
                    chatModel.name,
                    style: textStyle.textStyletitle(),
                  ),
                  subtitle: Text(
                    chatModel.message,
                    style: textStyle.textStyleSubtitle(),
                  ),
                  trailing: chatModel.isVisited
                      ? CircleAvatar(
                          radius: 10,
                          backgroundColor: appColors.green,
                          child: Text(
                            "${index + 1}",
                            style: TextStyle(
                              fontSize: 12,
                              color: appColors.white,
                            ),
                          ),
                        )
                      : null,
                );
              } else {
                return Container();
              }
            },
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {},
            child: Icon(Icons.circle_outlined, color: Colors.blue),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            backgroundColor: appColors.darkGreen,
            onPressed: () {
              _addChatDialogBox(context);
            },
            child: Icon(Icons.add_comment, color: appColors.white),
          ),
        ],
      ),
    );
  }
}
