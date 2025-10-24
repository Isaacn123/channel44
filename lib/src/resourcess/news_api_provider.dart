import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' show Client;
import '../models/news_feed_model.dart';
import 'package:dio/dio.dart';


class NewsFeedApiProvider{
//return (response.data as List).map((itemFeeds) => NewsFeedModle.fromJson(itemFeeds)).toList();
  Client client = Client();
  final api_key = "";
  Future<List<NewsFeedModle>> fetchNewsFeedsList() async {

    if (kDebugMode) {
      print("Entered Here NEWS ");
    }
    //http://localhost:8080/cafeDEVS/wp-json/wc/v3/posts
    //https://channel44-tv.com/wp-json/wc/v3/posts
    final response = await client.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?_embed"));

     if (kDebugMode) {
       print("RESPONSE::");
       print(json.decode(response.body));
     }

      if(response.statusCode == 200){
        final res = json.decode(response.body);
        return (res as List).map((itemFeeds) => NewsFeedModle.fromJson(itemFeeds)).toList();
      }else{
        throw Exception('Failed to Load Data Here nowwW');
      }

  }
}