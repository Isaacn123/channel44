 import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/src/Routes/newsDetailpage.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/dataAPi/databaseModel.dart';
import 'package:channel44/dataAPi/models_db/WorldnewsModel.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:channel44/pages/newsDetailpage.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:channel44/dataAPi/apiFetchData.dart';
import 'package:html/parser.dart';
import 'package:path_provider/path_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WorldNewsWidgetPage extends StatefulWidget{

  @override
  _WorldNewsWidgetPageState createState() => _WorldNewsWidgetPageState();
}

class _WorldNewsWidgetPageState extends State<WorldNewsWidgetPage> {

  late Future<List<WorldModel>> _worldpost;
 // Future<Directory> appDir =  getApplicationDocumentsDirectory();

  static bool live = false;

  var _data;

//  fetchIntermentPosts()

  @override
  void initState() {
    // TODO: implement initState
    _worldpost = getallWorldnewsHere();
    super.initState();
   // _worldpost = getallWorldnewsHere();
    _loadWorldnew();
    getImagesPath();

  }


  Future<String?> getImagesPath() async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String appDirPath = "${appDir.path}/Channel44Database.db";

    final DBDir = Directory(appDirPath);

    bool dirExists = await DBDir.exists();
    _data = getallWorldnewsHere();
    if (!dirExists) {
//       _loadfromApi();

      setState(() {
        Future.delayed(const Duration(seconds: 5), () {
          setState(() {
            // Here you can write your code for open new view
            _worldpost = getallWorldnewsHere();
          });
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return FutureBuilder(
      future: _worldpost,
      builder: ( context, snapshot){
        if(snapshot.hasData){
         // print(snapshot.data);

          if (snapshot.connectionState == ConnectionState.done) {

            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (BuildContext context, int index){
                WorldModel intWorldPost = snapshot.data![index];

                // print("MY---:::::$intWorldPost");
                var string = _Stringtohtml(
//                    live ? intWorldPost['excerpt']['rendered'] :
                    intWorldPost.subTitle

                );
                return GestureDetector(
                  onTap: (){
                    // Navigator.push(context, MaterialPageRoute(
                    //     // builder: (context) => NewsDetailPageWorld(NewsDataAPI: intWorldPost)
                    // ));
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
                            intWorldPost.featuredMediaUrl
                        ),
                      ),
                      title: AutoSizeText(
                        intWorldPost.title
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



        } else if(snapshot.hasError){
          return const Text("EROORRRRRR");
        }
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }


  _loadWorldnew() async {


    final  connectivityResult =  await (Connectivity().checkConnectivity());

    if(connectivityResult == ConnectivityResult.mobile){

      if (kDebugMode) {
        print("CONECTED NOW TO CHANNEL44  MOBILE");
      }
      if(live == false){

        var worldapi = SaveWorldNews();

        await worldapi.InsertallWorldNews();

        await Future.delayed(const Duration(seconds: 2));
        _worldpost = getallWorldnewsHere();
      }else{

        _worldpost = getallWorldnewsHere();
      }

    }else if( connectivityResult == ConnectivityResult.wifi){


      if (kDebugMode) {
        print("CONECTED NOW TO CHANNEL44  WIFI");
      }
      if(live == false){

        var worldapi = SaveWorldNews();

        await worldapi.InsertallWorldNews();

        await Future.delayed(const Duration(seconds: 2));
        _worldpost = getallWorldnewsHere();
      }else{

        _worldpost = getallWorldnewsHere();
      }

    } else{
      _worldpost = DatabaseHelper.instance.getWorldNews();
      if (kDebugMode) {
        print("NO CONNECTION ESTABLISHED" );
      }
    }






    //_worldpost = getallWorldnewsHere();
  }
}

_Stringtohtml(String parseHtml) {
  var document  = parse(parseHtml);

  String ParsedString = parse(document.body!.text).documentElement!.text;

  return ParsedString;
}

  Future<List<WorldModel>> getallWorldnewsHere () async{

  Future<List<WorldModel>> resp =  DatabaseHelper.instance.getWorldNews();
  return resp;
}





