import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/src/Routes/newsDetailpage.dart';
import 'package:channel44/src/bloc/news_feed_bloc.dart';
import 'package:channel44/src/bloc/worldnews_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../bloc/worldnews_bloc.dart';
import '../models/world_news_model.dart';
import 'package:html/parser.dart';
 class WorldNewsFeedList extends StatefulWidget{

  @override
  _WorldNewsFeedListState createState() => _WorldNewsFeedListState();
}

class _WorldNewsFeedListState extends State<WorldNewsFeedList> with AutomaticKeepAliveClientMixin<WorldNewsFeedList>{

   final  _onRefreshKey = GlobalKey<RefreshIndicatorState>();

   @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future<Null> onRefresh() async{
     _onRefreshKey.currentState?.show(atTop: false);
     await Future.delayed(const Duration(seconds: 2));

     setState(() {
       WorldNewsFeedList();
     });
     return null;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    worldbloc.dispose();
    super.dispose();
  }

   @override
   Widget build(BuildContext context) {
     super.build(context);
     worldbloc.fetchAllWorldNewsFeeds();
    // TODO: implement build
    return Scaffold(
      // body: new Center(
      //   child: Text("Worldnews"),
      // ),
     body: RefreshIndicator(
       onRefresh: onRefresh,
       key: _onRefreshKey,
       child: StreamBuilder(
         stream: worldbloc.allWorldNews,
         builder: (context, AsyncSnapshot<List<WorldNewsModel>> snapshot) {
            if(snapshot.hasData){
              return WorldnewBuilderList(snapshot);
            }
            if(snapshot.hasError || snapshot.connectionState == ConnectionState.none){
              return Center(child: Text("no Data available :${snapshot.error}"));
            }

            if(snapshot.data == null ){
              return const Center(child:
              Text("loading please wait..")

              );
            }
           return const Center( child:  CircularProgressIndicator());
         }
       ),
     ),



    );
  }

  Widget WorldnewBuilderList(AsyncSnapshot<List<WorldNewsModel>> snapshot) {

     // return new Center(
     //       child: Text("Worldnews"),
     //     );
    return worldList(snapshot);
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

 worldList(snapshot){
   return ListView.builder(
     itemCount: snapshot.data.length,
     itemBuilder: (BuildContext context, int index){

       WorldNewsModel intWorldPost = snapshot.data[index];

        if (kDebugMode) {
          print(intWorldPost.featured_media_url);
        }
       var string = _Stringtohtml(
//                    live ? intWorldPost['excerpt']['rendered'] :
            ''

       );
       var stringTitle = _Stringtohtml(
//                    live ? intWorldPost['excerpt']['rendered'] :
           intWorldPost.title.rendered

       );
       return GestureDetector(
         onTap: (){
           Navigator.push(context, MaterialPageRoute(
               builder: (context) => NewsDetailPageWorld(NewsDataAPI: intWorldPost)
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
//                          live ? intWorldPost['jetpack_featured_media_url'] :
                   image:
                    intWorldPost.featured_media_url

               ),
             ),
             title: AutoSizeText(
               // intWorldPost.title
                // intWorldPost.title.rendered
                stringTitle

               , maxLines: 2,  presetFontSizes: const [16, 15, 14],),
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

_Stringtohtml(String parseHtml) {
  var document  = parse(parseHtml);

  String ParsedString = parse(document.body!.text).documentElement!.text;

  return ParsedString;
}