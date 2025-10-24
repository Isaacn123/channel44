import 'package:channel44/models/Videos_model.dart';
class Channel{

  final String id;
  final String title;
  final String uplaodPlaylistId;
  final String subcriberCount;
  final String profilePictureId;
  final String videoCount;
  List<Video> videos;

  Channel({
    required this.id,
    required this.title,
    required this.uplaodPlaylistId,
    required this.subcriberCount,
    required this.videoCount,
    required this.profilePictureId,
    required this.videos

});

  factory Channel.fromMap(Map<String, dynamic> map){

    return Channel(
      id: map['id'],
      title: map['snippet']['title'],
      profilePictureId: map['snippet']['thumbnails']['default']['url'],
      subcriberCount: map['statistics']['subscriberCount'],
      videoCount: map['statistics']['videoCount'],
      uplaodPlaylistId: map['contentDetails']['relatedPlaylists']['uploads'], videos: []

    );
  }
}