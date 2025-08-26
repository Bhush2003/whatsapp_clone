import 'dart:core';

import 'chips.dart';
class ChatListModel{
  final bool isSent;
  final String chat;
  final String time;

  const ChatListModel({required this.isSent, required this.chat, required this.time});
}
class ChatModel{
  final String name;
  final String message;
  final bool isGroup;
  bool isStatus=false;
  String url="";
  String profileUrl="";
  bool isNotViewed=true;
  bool isVisited=true;
  List<ChatListModel> chats=[];
  List<bool> chipGroup=List.filled(ModelChips.modelChipsList.length, false,growable: true);
  ChatModel( {required this.name,required this.message,required this.isGroup,this.isVisited=true,});
}