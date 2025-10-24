import 'dart:async';

import 'package:channel44/utitlities/YoutubeApi.dart';
import 'package:flutter/material.dart';
// import 'package:gradient_app_bar/gradient_app_bar.dart';
//import 'package:media_player/data_sources.dart';
//import 'package:media_player/ui.dart';
//import 'package:media_player/media_player.dart';
import 'dart:io';
// import 'package:flutter_youtube/flutter_youtube.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';
// import 'package:flutter_youtube_view/flutter_youtube_view.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class PlayvideoLive extends StatefulWidget{
  const PlayvideoLive({super.key});

  @override
  _PlayvideoLiveState createState() => _PlayvideoLiveState();
}

class _PlayvideoLiveState extends State<PlayvideoLive> {


//    //http://192.168.10.100:1935/live/myStream/playlist.m3u8
//    //https://www.sample-videos.com/video123/mp4/720/big_buck_bunny_720p_2mb.mp4
//      http://flitsdesigns.com/77days/77_BUMPER.mp4
//      https://flitsdesigns.com/Privacy_Policy_apps/50841635_376723876439472_5732582975564939264_n.mp4"

  bool _isloading = false;

//  final Completer<WebViewController> _completerView = Completer<WebViewController>();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _isloading = true;
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: NewGradientAppBar(
        title: const Center( child: Text("", textAlign: TextAlign.center, style: TextStyle(fontSize: 22),),),
        // gradient: LinearGradient(
        //   colors: [
        //     Color(0xfff4181a),
        //     Color(0xff32032c),
        //   ]
        // ),
        gradient: const LinearGradient(colors: [Color(0xfff4181a), Color(0xff32032c)]),
        // backgroundColorStart: Color(0xfff4181a),
        // backgroundColorEnd:  Color(0xff32032c),
        elevation: 0.1,
      ),
      body: _myVideoContainer(),

    );
  }

  // //  initialUrl: "https://wowzaprod106-i.akamaihd.net/hls/live/1008228/67b41328/playlist.m3u8",

  _myVideoContainer() {
    return Center(

        child: Stack(
          children: const <Widget>[
               SizedBox.expand(
                 child: FittedBox(
                   fit: BoxFit.contain,
                   child: SizedBox(
                     width: 500,
                     height: 300,
                     // child:    FlutterYoutube.playYoutubeVideoByUrl(
                     //   apiKey: API_KEY,
                     //   videoUrl: "https://www.youtube.com/embed/live_stream?channel=UCgHTgUg9g6rQyHYf8brXc9Q",
                     //    // https://www.googleapis.com/youtube/v3/search?part=snippet&channelId=UCgHTgUg9g6rQyHYf8brXc9Q&eventType=live&maxResults=1&order=date&type=video&key=AIzaSyAeWYT8NpVe_FihtT-rtI_mqYVnIoxgxps
                     // )
                     // child: FlutterYoutubeView(params: YoutubeParam(
                     //     videoId: '',
                     //     showUI: false,
                     //     startSeconds: 0.0, // <option>
                     //     autoPlay: false
                     // )),
                   ),
                 ),
               ),

//            _isloading ? Container(
//                alignment: FractionalOffset.center,
//                child:  CircularProgressIndicator()
//            ) : Container(
//              color: Colors.transparent,
//            ),
         ],
        )
//            : CircularProgressIndicator(
//     valueColor: AlwaysStoppedAnimation<Color>(
//       Theme.of(context).primaryColor
//     ),
//   ),

    );
  }







}

//  _myVideoContainer(){
//
//    return Center(
//      child: _videoPlayerController.value.initialized
//          ? AspectRatio(
//        aspectRatio: _videoPlayerController.value.aspectRatio,
//        child: Vide"oPlayer(_videoPlayerController),
//      ) : Container()
//
//    );
//  }
//
//
//  @override
//  void dispose() {
//    // TODO: implement dispose
//    super.dispose();
//    _videoPlayerController.dispose();
//  }
//}

