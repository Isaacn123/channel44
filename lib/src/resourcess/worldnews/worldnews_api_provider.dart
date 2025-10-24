import 'package:http/http.dart' show Client;
import 'dart:async';
import 'dart:convert';
import '../../models/world_news_model.dart';

class WorldnewsApiProvider {
  Client client = new Client();
  final api_key = "";

  Future<List<WorldNewsModel>> fetchAllWorldNewsList() async{
     print("enterd");
    final response = await client.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=54,46"));

    print(response.body);

    if(response.statusCode  == 200){

      final jsonresp = json.decode(response.body);

      return (jsonresp as List).map((worldItems) => WorldNewsModel.fromJson(worldItems)).toList();

    }else{

      throw Exception("Failed to Load source posts....");
    }

  }
}
