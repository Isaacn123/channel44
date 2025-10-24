import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:channel44/models/Channel_modle.dart';
import 'package:channel44/models/Videos_model.dart';
import 'package:channel44/utitlities/YoutubeApi.dart';


class APISERVICES{

  APISERVICES.instantiate();
  static final APISERVICES intance = APISERVICES.instantiate();

   final String _baseUrl = "www.googleapis.com";
   final String channelId = "UCgw9YNTfxT1FM3lgivJaq1g";
   final String ApiKey = API_KEY;
   String _nextTokenPage = "";

  Future<Channel> fetchChannel({required String channelId}) async{

    Map<String, String>  parameter = {
      "part" : "snippet, contentDetails, statistics",
      "id" : channelId,
      "key" : API_KEY
    };

    Uri uri = Uri.https(_baseUrl, "/youtube/v3/channels", parameter);

    Map<String, String> headers = {
      HttpHeaders.contentTypeHeader : "application/json"
    };

    var response = await http.get(uri, headers: headers);

    if(response.statusCode == 200){
      Map<String, dynamic>  data = json.decode(response.body)['items'][0];

      Channel channel = Channel.fromMap(data);

      channel.videos = await fetchVideosFromPlaylist(
        playlistId: channel.uplaodPlaylistId
      );

      return channel;
    }else{

      throw json.decode(response.body)['error']['message'];
    }

  }



 Future<List<Video>> fetchVideosFromPlaylist({required String playlistId}) async {

    Map<String, String> parameter = {
      "part" : "snippet",
      "playlistId" : playlistId,
      "maxResults" : "8",
      "pageToken" : _nextTokenPage,
      "key" : API_KEY
    };

    Uri uri = Uri.https(_baseUrl, "/youtube/v3/playlistItems", parameter);

    final Uri uris = Uri.parse(
        'https://www.googleapis.com/youtube/v3/search?key=$ApiKey&part=snippet&type=video&maxResults=10${channelId != null ? '&channelId=$channelId' : '&playlistId=$playlistId'}&eventType=completed&order=date');

    Map<String , String> headers = {
      HttpHeaders.contentTypeHeader : "application/json"
    };


      var response = await http.get(uri, headers: headers);

      if( response.statusCode == 200){

        var data = json.decode(response.body);

        _nextTokenPage = data['nextPageToken'] ?? '';

        List<dynamic> jsonvideo = data['items'];

        List<Video> videos = [];

        jsonvideo.forEach(
                (json) => videos.add(
                Video.fromMap(json['snippet'])
            )
        );
        return videos;

      } else {
        throw json.decode(response.body)['error']['message'];
      }

    // }catch (error) {
    //   // Handle network or other errors
    //   if (kDebugMode) {
    //     print('Error making request: $error');
    //   }
    // }


 }


}