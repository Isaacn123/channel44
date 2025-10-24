import 'dart:async';
import 'dart:io';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:channel44/dataAPi/databaseModel.dart';
import 'package:channel44/dataAPi/dbWorldHelper.dart';
import 'package:channel44/dataAPi/newsModle.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:channel44/dataAPi/saveDataTwo.dart';
import 'package:channel44/src/Routes/DetailsPage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:path_provider/path_provider.dart';

// import 'package:background_fetch/background_fetch.dart';
import 'package:connectivity/connectivity.dart';



/// This "Headless Task" is run when app is terminated.
// void backgroundFetchHeadlessTask(String taskId) async {
//   print('[BackgroundFetch] Headless event received.');
//   BackgroundFetch.finish(taskId);
// }


class NewsWidgetPage extends StatefulWidget{

  //final List<newsData> _allListNews = newsData.allnews();

  @override
  _NewsWidgetPageState createState() => _NewsWidgetPageState();
}

class _NewsWidgetPageState extends State<NewsWidgetPage> {

  late Future<List<dynamic>> _posts;
  var data ;
  var _data;
  static bool _hasdata = false;

  bool loaded = false;
  int _status = 0;
  List<DateTime> _events = [];

  Future<Directory> appDir =  getApplicationDocumentsDirectory();




  //print("Build user $appDir");




  @override
  void initState() {
    // TODO: implement initState
    _data = getChannelNewsFromDB();
    super.initState();

   // _posts = getChannelNewsFromDB();
        _loadfromApi();
         SaveData();
       if(loaded){
         print("I AM NULL");

       } else{
         print("I HAVE DATA");
        // _data =  DatabaseHelper.instance.getAllMovies_world();
         if (kDebugMode) {
           print("i am Fetched ::: $_data");
         }
         loaded = true;


       }



  }







  @override
  Widget build(BuildContext context) {

   return const Center(
     child:  Text("NEWS FEEDS"),
   );
    // TODO: implement build

    // return new Padding(padding: new EdgeInsets.fromLTRB(16, 10.0, 16,10),
    //   child: ListItemContent(context),
    // );

  }


  _loadfromApi() async{

  final  _connectivityResult =  await (Connectivity().checkConnectivity());

     if(_connectivityResult == ConnectivityResult.mobile){

       print("CONECTED NOW TO CHANNEL44  MOBILE");

     var apiSavedata =SaveData();
     await  apiSavedata.fetchDataapiDATA();
     await Future.delayed(const Duration(seconds: 1));
       if (kDebugMode) {
         print(apiSavedata);
       }

     }else if( _connectivityResult == ConnectivityResult.wifi){


       print("CONECTED NOW TO CHANNEL44  WIFI");
       var apiSavedata =SaveData();
     await  apiSavedata.fetchDataapiDATA();
     await Future.delayed(const Duration(seconds: 1));

     } else{
       _data = DatabaseHelper.instance.retrieveNewsPosts();
       print("NO CONNECTION ESTABLISHED" );
     }

  }
}




Future<List<channelNews>> getChannelNewsFromDB() async {
  //var dbHelper = DatabaseHelper;
  Future<List<channelNews>> news = DatabaseHelper.instance.retrieveNewsPosts() ;
  return news;
}





