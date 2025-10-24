

import 'package:flutter/material.dart';
import 'package:channel44/models/Videos_model.dart';
import 'package:channel44/services/APIService.dart';
// import 'package:gradient_app_bar/gradient_app_bar.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayPage extends StatefulWidget{

  final String id;

  @override
  _VideoPlayPageState createState() => _VideoPlayPageState();

  VideoPlayPage({required this.id});

}

class _VideoPlayPageState extends State<VideoPlayPage>{

  late YoutubePlayerController _controller;

  late VoidCallback _listner ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.id ,
      flags: const YoutubePlayerFlags(
        hideControls: false,
        autoPlay: false,
        isLive: false,
        mute: false

      )
    );
_listner = (){
  setState(() {});
};

  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
       appBar: AppBar(
         title: new Text("Watch"),
       ),

      body: Container(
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
       child: Center(
        child: _myPlayer(),))
    );
  }

  _myPlayer (){
    return YoutubePlayer(
      controller: _controller,
showVideoProgressIndicator: true,
progressIndicatorColor: Colors.amber,
progressColors: const ProgressBarColors(
  playedColor: Colors.amber,
  handleColor: Colors.blueAccent
),
onReady: (){
        print("Ready");
        _controller.addListener(_listner);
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



}