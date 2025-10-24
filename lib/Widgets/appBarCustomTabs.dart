import 'package:channel44/src/ui/entertainment_news_list.dart';
import 'package:channel44/src/ui/health_news_list.dart';
import 'package:channel44/src/ui/local_news_list.dart';
import 'package:channel44/src/ui/news_feed_list.dart';
import 'package:channel44/src/ui/world_news_list.dart';
import 'package:flutter/material.dart';

import 'package:channel44/Widgets/news_Widget.dart';
import 'package:channel44/Widgets/Worldnews_Widget.dart';
import 'package:channel44/Widgets/Enttertainementnews_Widget.dart';
import 'package:channel44/Widgets/Healthnews_Widget.dart';
import 'package:channel44/Widgets/Politicalsnews_Widget.dart';


class CustomebodyContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DefaultTabController(
        length: 5,
        child: Scaffold(
          body: Container(
            padding: const EdgeInsets.only(top: 20),

            child: Column(
              children: <Widget>[
                const  TabBar(
                  isScrollable: true,
                  labelColor: Colors.black,
                  labelStyle: TextStyle(fontSize: 19, fontWeight: FontWeight.w400),
                  tabs: <Widget>[
                    Tab(text: "News"),
                    Tab(text: "World"),
                    Tab(text: "Entertainment"),
                    Tab(text: "Health"),
                    Tab(text: "Local")
                  ],
                ),

                Expanded(
                  flex: 2,
                  child: TabBarView(
                    children: <Widget>[
                      // new NewsWidgetPage(),
                      Semantics(
                          label: 'News Feed',
                          child: NewsFeedList()),
                      // new WorldNewsWidgetPage(),
                      Semantics(
                          label: 'World News',
                          child: WorldNewsFeedList()),
                      // new EntertainmentWidgetPage(),
                      Semantics(
                          label: 'Entertainment News',
                          child: EntertainmentNewsList()),
                      // new HealthNewsWidgetPage(),
                      Semantics(
                          label: 'Health News',
                          child: HealthNewsList()),
                      // new LocalWidgetPage()
                      Semantics(
                          label: 'Local News',
                          child: LocalNewsList())
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }
}