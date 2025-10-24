import 'package:channel44/src/models/health_model.dart';
import 'package:flutter/material.dart';
import 'package:channel44/models/newsData.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:html/parser.dart';



class HealthDetailPage extends StatelessWidget {

  late HealthModel NewsDataAPI;


  HealthDetailPage({Key? key, required this.NewsDataAPI}) : super(key: key);

  @override
  Widget build(BuildContext context) {
//    final _data = List<dynamic>.from(
//      todosData.map<dynamic>(
//            (dynamic item) => item,
//      ),
//    );
    // var json = jsonDecode(todosData);

    print(NewsDataAPI);
    String string = htmlsString(NewsDataAPI.title.rendered);
    // TODO: implement build
    return MaterialApp(
        title: "Channel44 News",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            platform: TargetPlatform.iOS
        ),
        home: Scaffold(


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

                    //    title: Text("Channel44 News"),
                    title: Container(
                      padding: const EdgeInsets.only(left: 60, right: 50),
                      child: Text(
                        string, style: TextStyle(fontSize: 20,),
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        textWidthBasis: TextWidthBasis.parent,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    //title:  AutoSizeText(NewsDataAPI.title,presetFontSizes: [40, 30, 24],textAlign: TextAlign.center, maxLines: 2)
                  ),
                ),
                stretch: true,

                // backgroundColor: Color(0xffa3acb1),
                elevation: 1,
                floating: true,
                primary: true,
                pinned: false,
                snap: false,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () {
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


              )
            ],
          ),


        )
    );
  }


  Widget mainCol() {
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


  Widget _imageSection() {
    return Container(
      child: Image.network(

        NewsDataAPI.featured_media_url,
//       todosData.news_image,
        height: 340,
        fit: BoxFit.cover,
      ),

    );
  }

  Widget _widgetShare() {
    return InkWell(

        onTap: () {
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
          child: const Icon(Icons.share, color: Colors.white,),
        )
    );
  }


  Widget _widgetTextdiscription() {
    return Container(
      padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),

      child: HtmlWidget(

        NewsDataAPI.content.rendered,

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


  Widget _titleSection() {
    var year = DateTime
        .parse(NewsDataAPI.date)
        .year
        .toString();
    var day = DateTime
        .parse(NewsDataAPI.date)
        .day
        .toString();
    var month = DateTime
        .parse(NewsDataAPI.date)
        .month
        .toString();
    var hour = DateTime
        .parse(NewsDataAPI.date)
        .hour
        .toString();
    var min = DateTime
        .parse(NewsDataAPI.date)
        .minute
        .toString();
    var sec = DateTime
        .parse(NewsDataAPI.date)
        .second
        .toString();
    var myDate = day + " -" + month + " -" + year + ", " + hour + " :" + min +
        " : " + sec;

    String textts = htmlsString(NewsDataAPI.title.rendered);

    return Container(
        padding: const EdgeInsets.all(35.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      textts,
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                    Text(
                      myDate,
                      style: const TextStyle(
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

  htmlsString(stringHtml) {
    var document = parse(stringHtml);
    String htmlDoc = parse(document.body!.text).documentElement!.text;

    return htmlDoc;
  }


}
