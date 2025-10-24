
class EntertainmentModel{

  int id ;
  int entertainmentNewsId;
  String title;
  String subTitle;
  String content;
  String date;
  String featuredMediaUrl;
  String link;

  EntertainmentModel({required this.id, required this.entertainmentNewsId, required this.title, required this.subTitle, required this.content,required this.date,required this.link, required this.featuredMediaUrl});

  factory EntertainmentModel.fromMap(Map<String, dynamic> json ) => EntertainmentModel(

    id: json['id'],
    entertainmentNewsId:  json['entertainmentNewsId'],
    title: json['title'],
    subTitle: json['subTitle'],
    content: json['content'],
    date: json['date'],
    link: json['link'],
    featuredMediaUrl: json['featuredMediaUrl'],

);

Map<String, dynamic> toMap() =>{

  "id": id,
  "entertainmentNewsId":  entertainmentNewsId,
  "title": title,
  "subTitle": subTitle,
  "content": content,
  "date": date,
  "link": link,
  "featuredMediaUrl": featuredMediaUrl,

};

}