class  WorldModel {
 int id ;
 int worldNewsId;
 String title;
 String subTitle;
 String content;
 String date;
 String featuredMediaUrl;
 String link;

 WorldModel({required this.id,required this.worldNewsId,required this.title,required this.content,required this.subTitle,required this.date,required this.featuredMediaUrl,required this.link });

 factory WorldModel.fromMap(Map<String, dynamic> json) => WorldModel(
   id: json['id'],
   worldNewsId: json['worldNewsId'],
   title: json['title'],
   content: json['content'],
   subTitle: json['content'],
   date: json['date'],
     featuredMediaUrl: json['featuredMediaUrl'],
   link: json['link']
 );

 Map<String, dynamic> toJson () =>{
   'id': id,
  "worldNewsId": worldNewsId,
   "title": title,
   "content": content,
   "subTitle": subTitle,
   "date" : date,
   "featuredMediaUrl" :featuredMediaUrl,
   "link": link
 };


 }