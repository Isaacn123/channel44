import 'package:http/http.dart' show Client;
import 'dart:async';
import 'dart:convert';
import '../../models/health_model.dart';

class HealthAPiProvider {

  Client client = Client();

  Future<List<HealthModel>> fetchHelthFeeds () async {
     print('enterted Health');
    final response = await client.get(Uri.parse('https://channel44tv.com/wp-json/wp/v2/posts?categories=66'));
    print(response.body);

    if(response.statusCode == 200){

      var hjson = json.decode(response.body);

      return (hjson as List).map((healthItem) => HealthModel.fromJson(healthItem)).toList();

    }else{

      throw Exception("Failed to Load Health Data From Rest Api");
      
    }
  }
}