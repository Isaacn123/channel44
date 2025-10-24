import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';



class NewsDetailPage extends StatelessWidget {

  final NewsDataAPI;



  NewsDetailPage({required Key key, @required this.NewsDataAPI}) : super(key: key);

  @override
  Widget build(BuildContext context) {



//    final _data = List<dynamic>.from(
//      todosData.map<dynamic>(
//            (dynamic item) => item,
//      ),
//    );
    // var json = jsonDecode(todosData);
    if (kDebugMode) {
    print(NewsDataAPI); }
    // TODO: implement build
    return MaterialApp(
        title: "Channel44 News",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            platform: TargetPlatform.iOS
        ),
        home: Scaffold(

//          appBar: new AppBar(
//            title: new Text("Details Page"),
//            backgroundColor: Colors.white,
//            leading: IconButton(
//              onPressed:  (){
//                Navigator.pop(context);
//              },
//              icon: Icon(Icons.arrow_back_ios, color: Colors.grey,),
//            ),
//          ),





          body: CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(

                flexibleSpace: const FlexibleSpaceBar(

                  title: Text("Channel44 News"),

                  //title:  AutoSizeText(NewsDataAPI.title,presetFontSizes: [40, 30, 24],textAlign: TextAlign.center, maxLines: 2)
                ),
                stretch: true,

                backgroundColor: Color(0xffa3acb1),
                elevation: 1,
                floating: true,
                primary: true,
                pinned: false,
                snap: false,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: (){
                    Navigator.pop(context);
                  },
                ),
              ),

//              SliverFillRemaining(
//
//                child: mainCol(),
//                ),

              SliverList(
                delegate: SliverChildListDelegate(
                    List<Widget>.generate(1, (i) {
                      return Column(
                        children: <Widget>[
                          _imageSection(),
                          _titleSection(),
                          _widgetTextdiscription()
                        ],
                      );
                    })
                ),


              )],
          ),




        )
    );

  }



  Widget mainCol(){

    return ListView(
      children: <Widget>[
        _imageSection(),
        _titleSection(),
        _widgetTextdiscription()

        //  _titleSection
        //    _imageSection
      ],
    );
  }


  Widget _imageSection (){
    return Container(
      child: Image.network(

        NewsDataAPI['jetpack_featured_media_url'],
//       todosData.news_image,
        height: 340,
        fit: BoxFit.cover,
      ),

    );
  }

  Widget _widgetShare (){
    return new InkWell(

        onTap: (){
          print("amTapped");
        },
        hoverColor: Colors.red,
        child: new Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
              color: Colors.black54,
              shape: BoxShape.circle
          ),
          child:  Icon(Icons.share, color: Colors.white,),
        )
    );
  }


  Widget _widgetTextdiscription(){
    return new Container(
      padding: EdgeInsets.fromLTRB(30, 0, 30, 0),

      child: HtmlWidget(

        NewsDataAPI['content']['rendered'],

        textStyle:TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w300
        ),

      ),
    );
  }
//  new Text(
//  // todosData.description,
//  HtmlWidget(todosData['content']['rendered']),
//
//
//
//  softWrap: true,
//  textAlign: TextAlign.justify,
//  ) ,


  Widget _titleSection(){

    var year = DateTime.parse(NewsDataAPI['date']).year.toString();
    var day = DateTime.parse(NewsDataAPI['date']).day.toString();
    var month = DateTime.parse(NewsDataAPI['date']).month.toString();
    var hour  = DateTime.parse(NewsDataAPI['date']).hour.toString();
    var min = DateTime.parse(NewsDataAPI['date']).minute.toString();
    var sec = DateTime.parse(NewsDataAPI['date']).second.toString();
    var myDate = day+" -"+ month + " -"+ year+  ", " + hour+" :"+ min + " : "+ sec;

    return Container(
        padding: EdgeInsets.all(35.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            new Expanded(
                child: new Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    new Text(
                      NewsDataAPI['title']['rendered'],
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                    new Text(
                      myDate,
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.black26
                      ),

                    ),
                  ],
                )

            ),
            _widgetShare()

          ],
        )
    );
  }



}





