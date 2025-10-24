
class StreamApi{

  final String channelId;
  final String title;
  final String description;
  final String url;

  StreamApi({required this.title, required this.channelId,required this.url, required this.description});


  factory StreamApi.fromMap(Map<String, dynamic> json) => StreamApi(

        title: json['title'],
        channelId: json['channelId'],
        description: json['description'],
        url: json['url']

  );

  Map<String,dynamic> Mapto() =>{

    "title": title,
    "channelId": channelId,
    "description": description,
    "url": url
  };
}