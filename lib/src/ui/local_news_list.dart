import 'package:channel44/src/Routes/LocalDetailpage.dart';
import 'package:channel44/src/models/local_model.dart';
import 'package:channel44/src/utils/IsaacCustomList.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../bloc/local_bloc.dart';
import 'dart:async';
import 'package:html/parser.dart';

class LocalNewsList extends StatefulWidget{

  @override
  _LocalNewsListState createState() => _LocalNewsListState();

  static newInstance(String s) {}
}

class _LocalNewsListState extends State<LocalNewsList> with AutomaticKeepAliveClientMixin<LocalNewsList>{

   var onRefreshKey = GlobalKey<RefreshIndicatorState>();

   Future<Null> onRefresh () async{
     onRefreshKey.currentState?.show(atTop: false);
     await Future.delayed(const Duration(seconds: 2));

     setState(() {
       LocalNewsList();
     });

     return null;
   }
  @override
  void dispose() {
    // TODO: implement dispose
    bloc_localnews.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
      bloc_localnews.fetchallLocalNewsFeeds();
    // TODO: implement build
    return Scaffold(
       body: RefreshIndicator(
         onRefresh: onRefresh,
         key: onRefreshKey,
         child: StreamBuilder(
           stream: bloc_localnews.allLocalnews,
           builder: (context, AsyncSnapshot<List<LocalModel>> snapshot){
             if(snapshot.hasData){
               return LocalBuilderList(snapshot);
             }
             if(snapshot.hasError || snapshot.connectionState == ConnectionState.none){
               return Center(child: Text("no Data available :${snapshot.error}"));
             }

             if(snapshot.data == null ){
               return const Center(child:
               Text("no data please wait...")

               );
             }
             return const Center( child: CircularProgressIndicator());
           },
         ),
       ),
    );
  }

  Widget LocalBuilderList(AsyncSnapshot<List<LocalModel>> snapshot) {

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: snapshot.data!.length,
      itemBuilder: (BuildContext context, int index) {
        LocalModel localDataData = snapshot.data![index];
        var string = _StringToHtml(localDataData.content.rendered);

        //var string = HtmlWidget(EnterTainsData['content']['rendered']);
        DateTime date = DateTime.parse(localDataData.date);
        String dateformat = DateFormat("dd.MM.yyy HH:mm").format(date);
        String mytitle = _StringToHtml(localDataData.title.rendered) ;
        return
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                  builder: (context) =>
                      LocalDetailPage(
                          NewsDataAPI: snapshot.data![index])
              ));
            },
            child: isaacImageWrapper(


              image: Container(

                decoration: const BoxDecoration(

                    color: Colors.blue
                ),

                child: FittedBox(
                    fit: BoxFit.cover,
                    child: Image.network(
                        localDataData.featuredMedia)
                ),

              ),

              title: mytitle,
              subTitle:
              string,
              date: "Date",
              PublishedDate: dateformat,
            ),
          );
      },
    );
  }

  _StringToHtml(String parseHtml) {
    var document = parse(parseHtml);

    var StringParsed = parse(document.body!.text).documentElement!.text;
    return StringParsed;
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}