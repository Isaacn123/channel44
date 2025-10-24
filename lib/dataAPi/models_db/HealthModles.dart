class HealthModels{
  int id ;
  int healthNewsId;
  String title;
  String subTitle;
  String content;
  String date;
  String featuredMediaUrl;
  String link;

  HealthModels({ required this.id, required this.healthNewsId, required this.title, required this.subTitle, required this.content, required this.date, required this.link, required this.featuredMediaUrl});

  factory HealthModels.fromMap(Map<String, dynamic> json ) => HealthModels(

    id: json['id'],
    healthNewsId:  json['healthNewsId'],
    title: json['title'],
    subTitle: json['subTitle'],
    content: json['content'],
    date: json['date'],
    link: json['link'],
    featuredMediaUrl: json['featuredMediaUrl'],

  );


  Map<String, dynamic> toMap() =>{
    "id": id,
    "healthNewsId": healthNewsId,
    "title": title,
    "subTitle": subTitle,
    "content": content,
    "date": date,
    "link": link,
    "featuredMediaUrl": featuredMediaUrl,
  };
}