
import 'dart:convert';
import 'dart:io';

import 'package:channel44/models/Channel_modle.dart';

import 'package:channel44/models/video_streamModel.dart';
import 'package:channel44/utitlities/YoutubeApi.dart';
import 'package:path/path.dart';

import 'package:http/http.dart' as http;



class StreamService {

  StreamService.instantiate();



  //turning our service class into Sigletone class

 static final StreamService instance = StreamService.instantiate();

 final String _baseUrl = "www.googleapis.com";

 Future<VideoStreamModel> fetchStreamVideo({required String channelId}) async{
   
   Map<String, String> parameters = {
    'part': 'snippet', 'contentDetails'
     'id' : channelId,
     'key' : API_KEY
   };

Uri uri = Uri.https(
  _baseUrl,
  "youtube/v3/video",
  parameters
);

//settingUp Header

 Map<String, String> header = {

   HttpHeaders.contentTypeHeader : "application/json"

 };

 var respomse = await http.get(uri, headers: header);

 if(respomse.statusCode == 200){

   Map<String,dynamic> data = json.decode(respomse.body)['items'][0];

   VideoStreamModel videoStreamModel = VideoStreamModel.fromMap(data);

//       videoStreamModel.liveBroadcastContent = await fetchStream(
//      //   broadcastId : videoStreamModel.uploadbroadcast;
//       );

       return videoStreamModel;
 } else{

   throw json.decode(respomse.body)['error']['message'];
 }


 }

  fetchStream({broadcastId}) {


  }




}