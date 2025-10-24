import 'package:flutter/material.dart';
import 'package:channel44/models/Channel_modle.dart';
import 'package:channel44/services/APIService.dart';
import 'package:channel44/models/Videos_model.dart';
import 'package:channel44/pages/VideoPlayPage.dart';
// import 'package:gradient_app_bar/gradient_app_bar.dart';
import 'package:new_gradient_app_bar/new_gradient_app_bar.dart';


class YoutubePage extends StatefulWidget{
  const YoutubePage({super.key});

  @override
  _youtubeState createState() => _youtubeState();
}

class _youtubeState extends State<YoutubePage>{

  late Channel _channel;

  bool _isloading = true;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _Channelinit();
  }

  _Channelinit() async {

  //    UCgHTgUg9g6rQyHYf8brXc9Q
  //OLD:::: UCvs6sYvrVabEqIW7MneWj6Q
  // Madam  UCh7ybbjIHhjOhK-VZ2tyvZg
  //   UCgw9YNTfxT1FM3lgivJaq1g
    Channel channel = await APISERVICES.intance
        .fetchChannel(
        channelId: "UCgw9YNTfxT1FM3lgivJaq1g"
    );
    setState(() {
      _channel = channel;
      _isloading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    if (_isloading){
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
        appBar: NewGradientAppBar(
          title: const Center( child: Text("Watch", textAlign: TextAlign.center, style: TextStyle(fontSize: 22),),),


          gradient: const LinearGradient(colors: [Color(0xfff4181a), Color(0xff32032c)]),
          // backgroundColorStart: Color(0xfff4181a),
          // backgroundColorEnd:  Color(0xff32032c),
          elevation: 0.1,
        ),
        body: _MycontentVideos());
  }

  _lordMorevideos() async{
    _isloading = true;
    List<Video>? moreVideos =  await APISERVICES.intance.fetchVideosFromPlaylist(
        playlistId: _channel.uplaodPlaylistId
    );

    List<Video> allVideos = _channel.videos..addAll(moreVideos!);
    setState(() {
      _channel.videos = allVideos;
    });

    _isloading = false;
  }

  _MycontentVideos(){



    return   _channel != null ?  NotificationListener<ScrollNotification>(
        onNotification:  (ScrollNotification scrollDetails){

          if(!_isloading &&
              _channel.videos.length != int.parse(_channel.videoCount) &&
              scrollDetails.metrics.pixels == scrollDetails.metrics.maxScrollExtent){
            //return
            _lordMorevideos();
          }

          return false;
        },
        child: ListView.builder(
          itemCount: 1 + _channel.videos.length,

          itemBuilder: (BuildContext content , int index){
            if(index == 0){

              return _buildProfileInfo();
            }
            Video video = _channel.videos[index -1];
            return _buildVideoinfo(video);
          },

        )
    ) : Center(
      child:  Semantics(
        label: 'Content Loader wail waiting to data. .',
        child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor
            )
        ),
      ),
    );
  }

  _buildVideoinfo(Video video) {
    return InkWell(
      onTap: (){
        Navigator.of(context).push(
            MaterialPageRoute(
                builder: (_) => VideoPlayPage(id:video.id)
            )
        );

      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        padding: EdgeInsets.all(10),
        height: 140,
        decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  offset: Offset(0,1),
                  blurRadius: 6
              )
            ]
        ),
        child: Row(
          children: <Widget>[
            Semantics(
              label: 'Channel Thumbnail picture',
              child: Image(
                image:  NetworkImage(video.thumbnailUrl),
                width: 150,
              ),
            ),
            const SizedBox(
              width: 10,
            ),

            Expanded(
                child:
                Semantics(
                  label: 'Channel Video title ${video.title}',
                  child: Text(
                    video.title,
                    style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black
                    ),
                  ),
                )
            ),
            const SizedBox(
              width: 10,
            ),

             Expanded(
              flex: 1,
                child : Semantics(
                    label: 'Channel Video play Icon ${Icons.play_circle_outline}',
                    child: const Icon(Icons.play_circle_outline))

            )
          ],
        ),
      ),
    );
  }


  _buildProfileInfo(){

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(20),
      height: 100,
      decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black12,
                offset: Offset(0,1),
                blurRadius: 6
            )
          ]
      ),
      child: Row(
        children: <Widget>[
          Semantics(
            label: 'Youtube Channel profile picture',
            child: CircleAvatar(
              radius: 31,
              child: Image(
                image:  NetworkImage(
                  _channel.profilePictureId,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12,),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Semantics(
                  label: 'Channel title ${_channel.title}',
                  child: Text(
                    _channel.title,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Semantics(
                  label: '${_channel.subcriberCount} subscribers',
                  child: Text(
                    '${_channel.subcriberCount} Subscriber',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black12
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }


}