import 'package:channel44/src/Routes/LocalDetailpage.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/dataAPi/models_db/LOCALModles.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:channel44/pages/newsDetailpage.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

import 'IsaacCustomList.dart';
import 'package:html/parser.dart';

import 'package:channel44/dataAPi/apiFetchData.dart';

class LocalWidgetPage extends StatefulWidget{


  @override
  _LocalWidgetPageState createState() => _LocalWidgetPageState();
}

class _LocalWidgetPageState extends State<LocalWidgetPage> {

  late Future<List<dynamic>>  _localnews;

  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(const Duration(milliseconds: 50),() {
      setState(() {
        // Here you can write your code for open new view
        _localnews = getallLocalnewsHere();
      });
    });


    super.initState();
    _loadLocalDatanew();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return FutureBuilder(
      future: _localnews,
      builder: (context , snapshot){
        if(snapshot.hasData){

          if (snapshot.connectionState == ConnectionState.done) {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data!.length,
              itemBuilder: (BuildContext context, int index) {
                LocalModles localDataData = snapshot.data![index];
                var string = _StringToHtml(localDataData.content);

                //var string = HtmlWidget(EnterTainsData['content']['rendered']);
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

                        decoration: const BoxDecoration( color: Colors.blue
                        ),

                        child: FittedBox(
                            fit: BoxFit.cover,
                            child: Image.network(
                                localDataData.featuredMediaUrl)
                        ),

                      ),
                      title: localDataData.title,
                      subTitle:
                      string,
                      date: "Date",
                      PublishedDate: "Dec 12 300 40",
                    ),
                  );
              },
            );
          }
        }
        return const  Center(
          child:  CircularProgressIndicator(),
        );
      },
    );
  }

  _loadLocalDatanew() async {

      final  connectivityResult =  await (Connectivity().checkConnectivity());

      if(connectivityResult == ConnectivityResult.mobile){

        if (kDebugMode) {
          print("CONECTED NOW TO CHANNEL44  MOBILE");
        }

        var localData = saveLocalDataDetails();

        await localData.SaveAllLocalData();

        await Future.delayed(const Duration(seconds: 1));

      }else if( connectivityResult == ConnectivityResult.wifi){


        if (kDebugMode) {
          print("CONECTED NOW TO CHANNEL44  WIFI");
        }
        var localData = saveLocalDataDetails();

        await localData.SaveAllLocalData();

        await Future.delayed(const Duration(seconds: 2));

      } else{
        _localnews = DatabaseHelper.instance.fetchLOCALNEWSData();
        if (kDebugMode) {
          print("NO CONNECTION ESTABLISHED" );
        }
      }

  }
}

_StringToHtml(String parseHtml) {
   var document = parse(parseHtml);

   var StringParsed = parse(document.body!.text).documentElement!.text;
   return StringParsed;
}

Future<List<LocalModles>> getallLocalnewsHere () async{

  Future<List<LocalModles>> resp =  DatabaseHelper.instance.fetchLOCALNEWSData();
  return resp;
}