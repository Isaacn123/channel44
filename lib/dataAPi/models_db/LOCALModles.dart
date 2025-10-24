class LocalModles{
  int id ;
  int LocalNewsId;
  String title;
  String subTitle;
  String content;
  String date;
  String featuredMediaUrl;
  String link;

  LocalModles({required  this.id, required this.LocalNewsId, required this.title,required this.subTitle,required this.content,required this.date,required this.link,required this.featuredMediaUrl});

  factory LocalModles.fromMap(Map<String, dynamic> json ) => LocalModles(

    id: json['id'],
    LocalNewsId:  json['LocalNewsId'],
    title: json['title'],
    subTitle: json['subTitle'],
    content: json['content'],
    date: json['date'],
    link: json['link'],
    featuredMediaUrl: json['featuredMediaUrl'],

  );


  Map<String, dynamic> toMap() =>{
    "id": id,
    "LocalNewsId": LocalNewsId,
    "title": title,
    "subTitle": subTitle,
    "content": content,
    "date": date,
    "link": link,
    "featuredMediaUrl": featuredMediaUrl,
  };
}