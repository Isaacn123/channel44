import 'dart:async';
import 'package:channel44/dataAPi/apiFetchData.dart';
import 'package:channel44/dataAPi/saveData.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';


class YoutubeLive extends StatefulWidget{
  const YoutubeLive({super.key});

  @override
  YoutubeLiveState createState() => YoutubeLiveState();
}

class YoutubeLiveState extends State<YoutubeLive> {


// // http://192.168.10.100:1935/live/myStream/playlist.m3u8
// // https://www.sample-videos.com/video123/mp4/720/big_buck_bunny_720p_2mb.mp4
// // http://flitsdesigns.com/77days/77_BUMPER.mp4
// // https://flitsdesigns.com/Privacy_Policy_apps/50841635_376723876439472_5732582975564939264_n.mp4"

  bool _isloading = false;

  late VoidCallback listner ;

  //final Completer<WebViewController> _completerView = Completer<WebViewController>();

  late YoutubePlayerController _controller;
  late Future<dynamic> _videoId;
  
  bool video_available = false;

  var _values ;

  var video_id;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    //_videoId.catchError();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadStreamapi();

    _videoId = fetchDataStream();

//    _isloading = true;
    listner = (){
      setState(() {});
    };

  }


  @override
  Widget build(BuildContext context) {
    // TODO: implement build


    return Scaffold(
      appBar: NewGradientAppBar(
        title: const Center( child: Text("Watch", textAlign: TextAlign.center, style: TextStyle(fontSize: 22),),),
        gradient: const LinearGradient(colors: [Color(0xfff4181a), Color(0xff32032c)]),
        elevation: 0.1,
      ),
      body: FutureBuilder(
          future: _videoId,
          builder: (context , snapshot) {
            if (snapshot.hasData) {

              if (kDebugMode) {
                print("SNAPSHOT K: ${snapshot.data}");
              }

               _values = snapshot.data[0]['id']['videoId'];
                                 // .elementAt(0) ?? ""
              return Semantics(
                label: 'Channel44 Youtube Live stream for services and other events',
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(

                      begin: Alignment.centerLeft,
                      end: Alignment(0.6, 0.5),
                      colors: [
                        //Color(0xffD7263D),
                        Color(0xff68121E),
                        Color(0xff02182B)
                      ]
                    )
                  ),
                  child:  Stack(
                    children: <Widget>[
                      Center(
                        child: _myPlayer(_values) ,
                      )
                    ],
                  ),
                ),
              );

            }
            return video_available ?  const Center( child: Text("No active streams found."),) : const Center(
              child: CircularProgressIndicator(),
            );
          }),

    );
  }


//  _myVideoContainer() {
//    return Center(
//
//        child: Stack(
//          children: <Widget>[
//          _myPlayer(_values),
//
//            _isloading ? Container(
//                alignment: FractionalOffset.center,
//                child:  CircularProgressIndicator()
//            ) : Container(
//              color: Colors.transparent,
//            ),
//          ],
//        )
////            : CircularProgressIndicator(
////     valueColor: AlwaysStoppedAnimation<Color>(
////       Theme.of(context).primaryColor
////     ),
////   ),
//
//    );
//  }




  _myPlayer (String value){
    return YoutubePlayer(
      controller: YoutubePlayerController(
          initialVideoId: value ,
          flags: const YoutubePlayerFlags(
              hideControls: false,
              autoPlay: false,
              isLive: true,
              mute: false

          )


      ),
      showVideoProgressIndicator: true,
      progressIndicatorColor: Colors.amber,
      progressColors: const ProgressBarColors(
          playedColor: Colors.amber,
          handleColor: Colors.blueAccent
      ),
      onReady: (){
        print("Ready");
       // _controller.addListener(_listner);
      },
      bottomActions: <Widget>[
        CurrentPosition(),
//        ProgressBar(isExpanded: true, colors: ProgressBarColors(
//          playedColor: Colors.deepPurple,
//          handleColor: Colors.redAccent
//        ),),

      ],
    );
  }

_loadStreamapi () async{

    var datarest = FetchStreamAPi();

      await datarest.FetchapiData();

}

Future<dynamic> datas () async{

    Future<dynamic> myrespo =  _loadStreamapi();

    return myrespo;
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

