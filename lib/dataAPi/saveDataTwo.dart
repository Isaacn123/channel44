import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:path/path.dart';

class SaveDataAPI {

  Future<List<dynamic>> SaveDataT() async {
    var dataApi = await http.get(
        Uri.parse("https://channel44-tv.com/wp-json/wp/v2/posts?_embed"),
        headers: {"Accept": "application/json"});

    var jsonApi = jsonDecode(dataApi.body);


    return jsonApi;
  }




}

