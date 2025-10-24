import 'dart:convert';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/dataAPi/databaseModel.dart';
import 'package:channel44/src/models/news_feed_model.dart';
import 'package:flutter/material.dart';
import 'package:channel44/models/newsData.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
// import 'package:gradient_app_bar/gradient_app_bar.dart';
import 'package:html/parser.dart';

class DetailPage extends StatelessWidget {

  late NewsFeedModle  todosData;

 late String string;

  DetailPage({Key? key, required this.todosData}) : super(key: key);


  @override
  Widget build(BuildContext context) {



//    final _data = List<dynamic>.from(
//      todosData.map<dynamic>(
//            (dynamic item) => item,
//      ),
//    );
    // var json = jsonDecode(todosData);

    print(todosData);
    // TODO: implement build
   string =  htmlString(todosData.title.rendered);
    return MaterialApp(
        title:"Channel44 News",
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

                flexibleSpace: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                         Color(0xfff4181a),
                         Color(0xff32032c),
                      ],

                    )
                  ),
                  child: FlexibleSpaceBar(

                    title: Container(
                       padding: const EdgeInsets.only(left: 60, right: 50),
                      child: Text(
                       string , style:const  TextStyle(fontSize: 20 ,),maxLines: 1,textAlign: TextAlign.center,textWidthBasis: TextWidthBasis.parent,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),



                    //title:  AutoSizeText(NewsDataAPI.title,presetFontSizes: [40, 30, 24],textAlign: TextAlign.center, maxLines: 2)

    //               title: new GradientAppBar(
    //
    //              title: Container(
    //              padding: EdgeInsets.only(top: 18.0,),
    //       child: Center( child: Text("het", textAlign: TextAlign.center, style: TextStyle(fontSize: 20),),)
    //
    //
    // ),
    //
    // backgroundColorStart: Color(0xfff4181a),
    // backgroundColorEnd:  Color(0xff32032c),
    // elevation: 0.1,
    // ),
                  ),
                ),
                stretch: true,

               // backgroundColor: Color(0xffa3acb1),
                elevation: 1,
                expandedHeight: 10,
                floating: true,
                primary: true,
                pinned: false,
                snap: false,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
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
/// todosData['_embedded']['wp:featuredmedia'][0]["source_url"],

  Widget _imageSection (){
  return Container(
     child: Image.network(
       todosData.featuredMedia,
//       todosData.news_image,
        height: 340,
        fit: BoxFit.cover,
     ),

  );
  }

  Widget _widgetShare (){
    return InkWell(

      onTap: (){
        print("amTapped");
      },
        hoverColor: Colors.red,
      child: Container(
        height: 30,
         width: 30,
        decoration: const BoxDecoration(
          color: Colors.black54,
         shape: BoxShape.circle
        ),
        child: const  Icon(Icons.share, color: Colors.white,),
      )
      );
  }


  Widget _widgetTextdiscription(){
    return Container(
      padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),

      child: HtmlWidget(
        todosData.content.rendered,

        textStyle: const TextStyle(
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

    var year = DateTime.parse(todosData.date).year.toString();
    var day = DateTime.parse(todosData.date).day.toString();
    var month = DateTime.parse(todosData.date).month.toString();
    var hour  = DateTime.parse(todosData.date).hour.toString();
    var min = DateTime.parse(todosData.date).minute.toString();
    var sec = DateTime.parse(todosData.date).second.toString();
    var myDate = day+" -"+ month + " -"+ year+  ", " + hour+" :"+ min + " : "+ sec;
    string = htmlString(todosData.title.rendered);
   return Container(
       padding: EdgeInsets.all(35.0),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: <Widget>[
    Expanded(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
    Text(
      string
      ,
      style: const TextStyle(
        fontSize: 20,
        color: Colors.black54,
        fontWeight: FontWeight.w500
      ),
    ),
      const Text(
      //  myDate,
        '',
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


  htmlString(string){
    var docs = parse(string);
    String document = parse(docs.body!.text).documentElement!.text;

    return document;
  }


}







