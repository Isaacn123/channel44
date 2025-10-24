
  class channelNews {

  final int id;
  final int News_Id;
  final String title;
  final String content;
  final String date;
  final String jetpack_featured_media_url;
  final String link;

  final String TABLENAME = "newsPosts";

channelNews({required this.id,required this.News_Id, required this.title,required this.content,required this.date,required  this.jetpack_featured_media_url,required this.link});

factory channelNews.fromMap(Map<String,dynamic> json) => new channelNews(
  id: json['id'],
  News_Id: json['News_Id'],
  title: json['title'],
  content: json['content'],
  date: json['date'],
    jetpack_featured_media_url: json['jetpack_featured_media_url'],
    link: json['link']
);

Map<String, dynamic> toMap(){
  return {'id':id,'News_Id': News_Id,'title': title, 'content': content, 'date': date, 'jetpack_featured_media_url': jetpack_featured_media_url, "link":link};
}
  }