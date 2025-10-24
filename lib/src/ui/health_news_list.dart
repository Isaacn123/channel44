import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/src/Routes/HealthDetailpage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import '../models/health_model.dart';
import '../bloc/health_bloc.dart';
import 'package:html/parser.dart';


class HealthNewsList extends StatefulWidget{
  @override
  _HealthNewsListState createState() => _HealthNewsListState();
}

class _HealthNewsListState extends State<HealthNewsList> with AutomaticKeepAliveClientMixin<HealthNewsList> {

  var onRefreshKey = GlobalKey<RefreshIndicatorState>();


  Future<Null> onRefresh() async{
    onRefreshKey.currentState?.show(atTop: false);
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      HealthNewsList();
    });
    return null;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    bloc_health.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    bloc_health.fetchallHealthFeeds();
    // TODO: implement build
    return Scaffold(
       body: RefreshIndicator(
         onRefresh: onRefresh,
         key: onRefreshKey,
         child: StreamBuilder(
           stream: bloc_health.fetchallHealth,
           builder: (context, AsyncSnapshot<List<HealthModel>> snapshot){

             if(snapshot.hasData){

               return HealthBuilderList(snapshot);

             }

             if(snapshot.hasError || snapshot.connectionState == ConnectionState.none){
               return Center(child: Text("no Data available :${snapshot.error}"));
             }

             if(snapshot.data == null ){
               return const Center(child:
               Text("there are no results to display")

               );
             }

             return Center( child:  new CircularProgressIndicator());
           },
         ),
       )
    );
  }

  Widget HealthBuilderList(AsyncSnapshot<List<HealthModel>> snapshot) {
    return ListView.builder(
      itemCount: snapshot.data!.length,
      itemBuilder: (BuildContext context, int index){
        HealthModel healthPost = snapshot.data![index];
        if (kDebugMode) {
          print('MY HELTH ID::: ${healthPost.id}');
        }
        var string = _parseHtlstring(
            ''
        );

        String mytitle = _parseHtlstring(healthPost.title.rendered);
        return  GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(
                builder: (context)=> HealthDetailPage(NewsDataAPI: snapshot.data![index])
            ));
          },
          child: Card(
            child: ListTile(
              leading: ConstrainedBox(
                constraints: const BoxConstraints(
                    maxWidth: 84,
                    maxHeight: 84,
                    minHeight: 44,
                    minWidth: 44
                ),
                child: FadeInImage.assetNetwork(

                  placeholder: "assets/images/thumbnailPlaceholder.jpeg",
                  image: healthPost.featured_media_url,
                ),
              ),
              title: AutoSizeText(

                 mytitle,
                maxLines: 2,  presetFontSizes: [16, 15, 14],),
              subtitle:
              AutoSizeText(string, maxLines: 2, style: const TextStyle()),

              trailing: const Icon(Icons.more_vert),
              isThreeLine: true,
            ),
          ),
        );
      },
    );
  }

  _parseHtlstring(String s) {
    var document = parse(s);
    String parsedString = parse(document.body!.text).documentElement!.text;
    return parsedString;
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}