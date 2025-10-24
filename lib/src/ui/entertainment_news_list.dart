import 'package:channel44/src/Routes/EntertainmentDetailpage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/entertainment_model.dart';
import '../bloc/entertainment_bloc.dart';
import 'package:html/parser.dart';


class EntertainmentNewsList extends StatefulWidget{

  @override
  _EntertainmentNewsListState createState() => _EntertainmentNewsListState();
}

class _EntertainmentNewsListState extends State<EntertainmentNewsList> with AutomaticKeepAliveClientMixin<EntertainmentNewsList> {

  var onRefreshKey = GlobalKey<RefreshIndicatorState>();

  @override
  void setState(fn) {
    // TODO: implement setState
    super.setState(fn);

  }

  Future<Null> onRefresh() async{
    onRefreshKey.currentState?.show(atTop: false);
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      EntertainmentNewsList();
    });
    return null;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    bloc_entertainment.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    bloc_entertainment.fetchallEntertainmentsFeeds();
    // TODO: implement build
    return Scaffold(

      body:  RefreshIndicator(
        onRefresh: onRefresh,
        key: onRefreshKey,
        child: StreamBuilder(
          stream: bloc_entertainment.fetchallEntertainment,
          builder: (context, AsyncSnapshot<List<EntertainmentModel>> snapshot){

              if(snapshot.hasData){

                return EntertainmentBuildList(snapshot);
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
      )
    );
  }

  Widget EntertainmentBuildList(AsyncSnapshot<List<EntertainmentModel>> snapshot) {

    return  GridBuilder(snapshot);

  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

  GridBuilder(AsyncSnapshot<List<EntertainmentModel>> snapshot) {

    return GridView.count(
        crossAxisCount: 2,
        children: List.generate(snapshot.data!.length, (i) {

          EntertainmentModel feedEntertain = snapshot.data![i];
          if (kDebugMode) {
            print(feedEntertain.date);
          }
          String htmldocTitle = htmlString(snapshot.data![i].title.rendered);

          return GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context) => EntertainmentDetailPage(NewsDataAPI: snapshot.data![i])
              ));
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                    child: Card(
                        clipBehavior: Clip.antiAlias,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                              snapshot.data![i].featured_media_url
                              , fit: BoxFit.cover
                          ),

                        )
                    )

                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Text(htmldocTitle, style: const  TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),
                      // Text(myDate)
                    ],
                  ),
                )
              ],
            ),
          );
        }));

  }

  htmlString(html){
    var document = parse(html);
    String docs = parse(document.body!.text).documentElement!.text;

    return docs;
  }

}

