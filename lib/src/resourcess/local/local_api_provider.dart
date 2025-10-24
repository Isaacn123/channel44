import 'package:http/http.dart' show Client;
import 'dart:async';
import 'dart:convert';
import '../../models/local_model.dart';

class LocalApiProvider{
  
  Client client = new Client();
  
  Future<List<LocalModel>> fetchLocalFeeds () async{
    print('entered Localnews');
    final response = await client.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=47"));

    print(response.body);

    if(response.statusCode == 200){
      var rrss = json.decode(response.body);
      return (rrss as List).map((localNews) => LocalModel.fromJson(localNews)).toList();
    }else{

      throw Exception('Error Here Local');
    }

  }
}