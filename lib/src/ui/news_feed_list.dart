import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/src/Routes/DetailsPage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../bloc/news_feed_bloc.dart';
import '../models/news_feed_model.dart';
import 'package:html/parser.dart';
class NewsFeedList extends StatefulWidget{

  @override
  _NewsFeedListState createState() => _NewsFeedListState();
}

class _NewsFeedListState extends State<NewsFeedList>  with AutomaticKeepAliveClientMixin<NewsFeedList>{
   var data;
  late ScrollController  controller;
   var refreshKey = GlobalKey<RefreshIndicatorState>();
   bool isTimeOut = false;
   bool isLoading = true;
   Future<Null> refreshList() async {
     refreshKey.currentState?.show(atTop: false);
     await Future.delayed(Duration(seconds: 2));


     setState(() {
       new NewsFeedList();
     });

     return null;
   }


  @override
  void setState(fn) {
    // TODO: implement setState
    super.setState(fn);

    Timer(const Duration(seconds: 10), () {
      if (!mounted) return;
        setState(() {
          isTimeOut = true;
          isLoading = false;
          });
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
   // bloc.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bloc.fetchAllFeeds();
    // TODO: implement build

    return Scaffold(



      body:Semantics(
        label: 'Refresh content, please wait will new updates are being retrieved.',
        child: RefreshIndicator(

          onRefresh: refreshList,
        key: refreshKey,

          child: StreamBuilder(
          stream: bloc.allNewFeeds,
          builder:  (context, AsyncSnapshot<List<NewsFeedModle>> snapshot){
            if (kDebugMode) {
              print("Data Here no");
            }
            print(snapshot.error);
            if(snapshot.connectionState == ConnectionState.waiting && !isTimeOut){
              return Semantics(
                  label: 'Loading content, please wait.',
                  child: const Center( child:  CircularProgressIndicator()));
            }else if (isTimeOut) {
              // Timeout has been reached
              return const Center(child: Text('Loading taking too long, check your internet connection.'));
            } else if( snapshot.hasError){
              return Semantics(
                  label: 'Data has error.please try again',
                  child: Center(child: Text("Error: ${snapshot.error}")));
            } else if(snapshot.data == null || snapshot.data!.isEmpty)
              {
                return Center(child: Semantics(
                    label: 'Content not available',
                    child: const Text('No data found.')));
              } else if (!snapshot.hasData) {
              // No data available
              return const Center(child: Text('No data available'));
            }else{

              return BuilderList(snapshot);

            }

          },
        ),
        ),
      )


    );
  }


  Widget BuilderList(AsyncSnapshot<List<NewsFeedModle>> snapshot) {

   // return Center(child: Text("News"),);

    return snapshot.data!.length == null ? const Center(child:  Text("Error Connecting")) : ListView.builder(
      itemCount: snapshot.data!.length,
      // itemBuilder: _getItemNews,
      itemBuilder: (BuildContext context, int index) {
        NewsFeedModle myDataposts = snapshot.data![index];
        if (kDebugMode) {
          print("Mydata_PostHERENEWS");
          print(myDataposts);
        }



        var year = DateTime
            .parse(myDataposts.date)
            .year
            .toString();
        var day = DateTime
            .parse(myDataposts.date)
            .day
            .toString();
        var hour = DateTime
            .parse(myDataposts.date)
            .hour
            .toString();
        var myDate = day + "," + year + " :" + hour;

      String html = htmlString(myDataposts.title.rendered);
        return Column(
          children: <Widget>[
            GestureDetector(
                onTap: () {
                  if (kDebugMode) {
                    print(snapshot.data![index]);
                  }
                  Navigator.push(context,
                      MaterialPageRoute(

                          builder: (context) =>
                              DetailPage(todosData: myDataposts)
                      ));
                }
                ,
                child: Semantics(
                  label: 'Tap for more details about the post',
                  button: true,
                  child: Card(

                      margin: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                      child: Stack(
                        children: <Widget>[
                          FadeInImage.assetNetwork(
                            placeholder: 'assets/images/thumbnailPlaceholder.jpeg',
                            image: myDataposts.featuredMedia ,
                            fit: BoxFit.cover,
                          ),

                          // Image.network(
                          //   'assets/images/thumbnailPlaceholder.jpeg',
                          //   image: myDataposts.jetpack_featured_media_url,
                          //   fit: BoxFit.cover,
                          //
                          // ),
                          Positioned(
                              bottom: 12,
                              left: 12,
                              right: 10,
                              child: Container(
                                height: 40,
                                color: const Color(0xFFa3acb1)
                                    .withOpacity(0.5),

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start,
                                  crossAxisAlignment: CrossAxisAlignment
                                      .start,
                                  children: <Widget>[
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 8, top: 3),
                                      child: AutoSizeText(

                                             html,
                                        presetFontSizes: const [
                                          15,
                                          14,
                                          12
                                        ],
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight
                                                .w500,
                                            color: Colors.white),
                                        maxLines: 2,

                                      ),
                                    )


                                  ],
                                ),
                              )

//
                          )
                        ],
                      )
                  ),
                )
            ),

          ],
        );
      },
    );

  }

   htmlString(string){
     var docs = parse(string);
     String document = parse(docs.body!.text).documentElement!.text;

     return document;
   }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

}