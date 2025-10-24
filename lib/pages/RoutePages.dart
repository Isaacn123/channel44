import 'package:channel44/Widgets/customTabPages.dart';
import 'package:channel44/pages/SettingPage.dart';
import 'package:channel44/pages/homePage.dart';
import 'package:channel44/pages/playVideoLive.dart';
import 'package:channel44/pages/watchLiveVideo.dart';
import 'package:channel44/pages/youtubePage.dart';
import 'package:flutter/material.dart';

class RoutePage extends StatefulWidget {
  @override
  _State createState() => _State();
}

class _State extends State<RoutePage> {

  int  _seletedIndex = 0;

  final List<Widget> _ChildPages = [
    CustomTabPages(child: HomePage()),
    CustomTabPages(child: const YoutubeLive()),
   // new CustomTabPages(child:  PlayvideoLive()),
    CustomTabPages(child: const YoutubePage()),
    CustomTabPages(child: SettingPage(),)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _ChildPages[_seletedIndex],

      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _seletedIndex,
          onTap: (value){
            setState(() {
              _seletedIndex = value;
            });
          },
          items: [
        const BottomNavigationBarItem(label: "Home" ,icon: Icon(Icons.home)),
        BottomNavigationBarItem(label: "WatchLive",
            activeIcon: Image.asset("assets/images/Live_Recording.png", scale: 2.0, color:const Color(0xfff4181a)),
            icon: Image.asset("assets/images/Live_Recording.png",color: const Color(0xFF06244e), scale: 2.0,)),
        BottomNavigationBarItem(label: "Youtube", activeIcon:  Image.asset("assets/images/youtube.png", scale: 2.1, color:const Color(0xfff4181a)),
            icon: Image.asset("assets/images/youtube.png", scale: 2.1,)),
        const BottomNavigationBarItem(label: "Settings"  ,icon: Icon(Icons.settings))

      ]),

    );
  }
}
