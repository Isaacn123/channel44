import 'package:channel44/dataAPi/databaseHelper.dart';
import 'package:channel44/dataAPi/models_db/EntertainmentModel.dart';
import 'package:channel44/dataAPi/models_db/HealthModles.dart';
import 'package:channel44/dataAPi/models_db/LOCALModles.dart';
import 'package:channel44/dataAPi/models_db/WorldnewsModel.dart';
import 'package:flutter/foundation.dart';

import 'newsModle.dart';

import  'package:dio/dio.dart';

 class SaveData {

   Future<List<Null>> fetchDataapiDATA () async{

      Response aApi = await  Dio().get("https://channel44tv.com/wp-json/wp/v2/posts?_embed");

      //print('DATAT:::::::::AGAIN :::::::::::::::');

      return (aApi.data as List).map( (newsApidata) {

        print(":::::NEWSFEED::::");
        if (kDebugMode) {
          print(newsApidata);
        }
          var restapi = Map<String, dynamic>.from(newsApidata);
        List<dynamic> list = <dynamic>[];
         var ar = restapi['_embedded']["wp:featuredmedia"] ;
          for(var i = 0; i < ar.length; i++){
             list[i];
          }
          print("LIST");
        if (kDebugMode) {
          print(list[0].source_url);
        }
      var data =   Map<String, dynamic>.from(newsApidata);
        print(":::::FEEDS-URL::::");
        // print(data['_embedded']["wp:featuredmedia"][0]['source_url']);

         Map<String, dynamic> map2 ={
           "News_Id":data['id'],
          "title":data['title']['rendered'],
          "content": data['content']['rendered'],
          "date": data['date'],
          "jetpack_featured_media_url" : data['jetpack_featured_media_url'],
          "link": data['link']
        };

           print(":::::::::: DATA INSERTED FROM NEWSFEED");

        DatabaseHelper.instance.CreateNEwsAPIDATA(NEWS.fromJson(map2));

         // DatabaseWorldHelper.instance.insertFirstData(NEWS.fromJson(map2));

      }).toList();




   }

 }


 class SaveWorldNews {

   Future<List<void>> InsertallWorldNews () async{

   //  Response response = await Dio().get("https://channel44-tv.com/wp-json/wp/v2/posts?categories=54,46");

    Response response = await Dio().get("http://192.168.43.210:8080/cafeDEVS/wp-json/wc/v3/posts");
      return (response.data as List).map( (returnedData){
        //print('DATAT::::::::::$response::::::::::::::');

            var data = Map<String, dynamic>.from(returnedData);
             Map<String, dynamic> myMappedData ={
               "worldNewsId":data['id'],
               "title" : data['title']['rendered'],
               "subTitle": data['excerpt']['rendered'],
               "content" : data['content']['rendered'],
               "date" : data['date'],
               "featuredMediaUrl" : data['jetpack_featured_media_url'],
               "link": data['link']
             };
            print(":::::::::: DATA INSERTED FROM WORLDFEED");
         DatabaseHelper.instance.CreateWorldNewsApi(WorldModel.fromMap(myMappedData));
      }).toList();

   }
 }


 class saveHealthData {

//
   Future<List<void>> fetchHealthPosts() async {

     Response response = await Dio().get(
         "https://channel44tv.com/wp-json/wp/v2/posts?categories=66");

     return (response.data as List).map((healthData) {
      // print('HERE IS HEA:TH DATA :::: $healthData');
        var maps = Map<String, dynamic>.from(healthData);

       Map<String, dynamic> saveHealth = {

         "healthNewsId":maps['id'],
         "title" : maps['title']['rendered'],
         "subTitle": maps['excerpt']['rendered'],
         "content" : maps['content']['rendered'],
         "date" : maps['date'],
         "featuredMediaUrl" : maps['jetpack_featured_media_url'],
         "link": maps['link']

       };
       print(":::::::::: DATA INSERTED FROM INTO HEALTH");
       DatabaseHelper.instance.insertintoHealthtable(HealthModels.fromMap(saveHealth));

     }).toList();
   }

 }


 class saveEntertainmentData {

   // EntertainmentModel
   Future<List<void>> SaveAllEntertaniment () async{

     Response response = await Dio().get("https://channel44tv.com/wp-json/wp/v2/posts?categories=65,44,41,45");

      return ( response.data as List).map( (mapped){

       // print(" HERE IS THE RETURNED DST :: $mapped");

        var mapss = Map<String,dynamic>.of(mapped);
        Map<String, dynamic> saveJsonEntertainment = {
          "entertainmentNewsId":mapss['id'],
          "title" : mapss['title']['rendered'],
          "subTitle": mapss['excerpt']['rendered'],
          "content" : mapss['content']['rendered'],
          "date" : mapss['date'],
          "featuredMediaUrl" : mapss['jetpack_featured_media_url'],
          "link": mapss['link']
        };

        print(":::::::::: DATA INSERTED FROM INTO ENTERTAINMENT");

        DatabaseHelper.instance.insertInToEntertainmentTable(EntertainmentModel.fromMap(saveJsonEntertainment));

      }).toList();
   }
 }


class saveLocalDataDetails {
  // LocalModles
  Future<List<void>> SaveAllLocalData () async{

    Response response = await Dio().get("https://channel44tv.com/wp-json/wp/v2/posts?categories=47");

    return ( response.data as List).map( (mapped){

      // print(" HERE IS THE RETURNED DST :: $mapped");

      var mapss = Map<String,dynamic>.of(mapped);
      Map<String, dynamic> saveJsonLocalData = {
        "LocalNewsId":mapss['id'],
        "title" : mapss['title']['rendered'],
        "subTitle": mapss['excerpt']['rendered'],
        "content" : mapss['content']['rendered'],
        "date" : mapss['date'],
        "featuredMediaUrl" : mapss['jetpack_featured_media_url'],
        "link": mapss['link']
      };

      print(":::::::::: DATA INSERTED FROM INTO LOCALNEWS");

      DatabaseHelper.instance.insertInToLOcalNewsTable(LocalModles.fromMap(saveJsonLocalData));

    }).toList();
  }
}

   class  FetchStreamAPi {
     // StreamApi
      Future<List<void>> FetchapiData () async{

        //https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&embed/live_stream&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok
       // https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&embed/live_stream&maxResults=1&order=date&type=video&key=AIzaSyAeWYT8NpVe_FihtT-rtI_mqYVnIoxgxps
        
        Response response = await Dio().get("https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyDc8ojrhgt7_AStSuXzvvwxqYvgPdh2uok");
         // print("DATATATA::::::::::${response.data['items']} :::::::::::::");
        return (response.data['items'] as List).map( (maps){

       //   print("REST :::::: $maps");

         var mapss =  Map<String,dynamic>.of(maps);

          Map<String, dynamic> StreamJsonApiData = {
               "videoId": mapss['id']['videoId']

          };

         //print("REST :::::: $StreamJsonApiData");

        }).toList();
      }
   
    }