import 'package:doc_care/features/calendar/calendar.dart';
import 'package:doc_care/features/chat/homechat.dart';
import 'package:doc_care/features/home/home.dart';
import 'package:doc_care/features/profile/profile.dart';
import 'package:doc_care/features/search/search.dart';
import 'package:flutter/material.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  PageController pageController = PageController();

  void navigation(int index) {
    pageController.jumpToPage(index);
  }

  int currentindex = 0;

  void onPagechange(int index) {
    setState(() {
      currentindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        onPageChanged: onPagechange,
        controller: pageController,
        children: [Home(), Homechat(), Search(), Calendar(), Profile()],
      ),
      bottomNavigationBar: BottomNavigationBar(
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xFF247CFF),
          unselectedItemColor: Colors.blueGrey,
          backgroundColor: Colors.white,
          onTap: navigation,
          currentIndex: currentindex,
          items: [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.chat,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.search,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.calendar_month,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.person,
                ),
                label: '')
          ]),
    );
  }
}
