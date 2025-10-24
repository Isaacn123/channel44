
import 'package:http/http.dart' show Client;
import 'dart:async';
import 'dart:convert';
import '../../models/entertainment_model.dart';


class EntertainmentApiProvider{

  Client client = new Client();
  final api_key ="";

  Future<List<EntertainmentModel>> fetchAllEntertainments () async{
     print('am in Entertainments');
    final response = await client.get(Uri.parse("https://channel44tv.com/wp-json/wp/v2/posts?categories=65,44,41,45"));

    print(response.body);
    var jsson = json.decode(response.body);

    if(response.statusCode == 200){

      return (jsson as List).map((entertainmentItems) => EntertainmentModel.fromJson(entertainmentItems)).toList();

    }else{
      throw Exception('Failed to Load Entertainment Feeds');
    }

  }
}