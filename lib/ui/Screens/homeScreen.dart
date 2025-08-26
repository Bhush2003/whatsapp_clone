import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:whatsup_clone/ui/Screens/updateScreen.dart';

import '../../framework/Helper/homeScreenHelper/homeScreenHelper.dart';
import '../../framework/Models/app_bar_content_list.dart';
import '../../framework/Thems/colors.dart';
import '../../framework/Thems/textStyleApp.dart';
import 'callScreen.dart';
import 'chat.dart';
import 'communities.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  AppLightColors appColors = AppLightColors();
  TextStyleApp textStyleApp=TextStyleApp();
  int _pageIndex = 0;

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  void _setPageToPageView(int index) {
    setState(() {
      _pageIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.white,
      appBar: AppBar(
        leadingWidth: 5,
        backgroundColor: appColors.white,
        title: AppBarContentList.appBarContentList[_pageIndex]["title"],
        actions: AppBarContentList.appBarContentList[_pageIndex]["actions"],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index){
          setState(() {
            _pageIndex=index;
          });
        },
        children: [const ChatPage(),const UpdateScreen(),const Communities(),const CallsScreen()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _pageIndex,
        onTap: _setPageToPageView,
        type: BottomNavigationBarType.fixed,
        backgroundColor: appColors.white,
        selectedItemColor: appColors.black,
        unselectedLabelStyle: TextStyle(color: appColors.back),
        selectedLabelStyle: textStyleApp.selectedLabelStyle(),
        items: [
          BottomNavigationBarItem(
            icon: bottomNavigationItemWidget(index: 0, icon: Icon(Icons.chat), pageIndex: _pageIndex),
            label: "Chats",
          ),
          BottomNavigationBarItem(
            icon: bottomNavigationItemWidget(index: 1, icon: SvgPicture.asset("assets/Icons/Ico.svg"), pageIndex: _pageIndex),
            label: "Update",
          ),
          BottomNavigationBarItem(
            icon: bottomNavigationItemWidget(index: 2, icon: Icon(Icons.supervisor_account), pageIndex: _pageIndex),
            label: "Communities",
          ),
          BottomNavigationBarItem(
              icon:  bottomNavigationItemWidget(index: 3, icon: Icon(Icons.call), pageIndex: _pageIndex),
              label: "Calls"),
        ],
      ),
    );
  }
}
