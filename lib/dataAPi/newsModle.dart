

//import 'dart:convert';

//List<NEWS> datFromJson(String str) => List<NEWS>.from(json.decode(str).map((x) => NEWS.fromJson(x)));
//
//
//String  NEWToJson(List<NEWS> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class NEWS {
    int id;
    int News_Id;
   String date;
   String link;
   String title;
   String content;
   String jetpack_featured_media_url;

  NEWS ({ required this.id,required this.News_Id,required this.title,required this.date,required this.content, required this.jetpack_featured_media_url, required this.link});

  factory NEWS.fromJson(Map<String, dynamic> json) => NEWS(
       id: json['id'],
      News_Id: json['News_Id'],
      title: json["title"],
      content: json['content'],
      jetpack_featured_media_url: json['jetpack_featured_media_url'],
      date: json['date'],
      link: json['link']


  );


  Map<String, dynamic> toJson ()=>{
     "id": id,
    "News_Id": News_Id,
    "title": title,
    "content" : content,
    "jetpack_featured_media_url" : jetpack_featured_media_url,
    "date" : date,
    "link": link


  };
}

