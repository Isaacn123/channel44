
class NewsFeedModle{



  late int _id;
  late Title _title;
  late Content _content;
  late String _featuredMedia;
  late String _date;
  late String _slug;
  late Guid _guid;

  NewsFeedModle.fromJson(Map<String,dynamic> parseJson){
    // print(parseJson['results'].length);
    _title = Title(parseJson['title']);
    _content = Content(parseJson['content']);
    _id = parseJson['id'];
    _date = parseJson['date_gmt'];
    // _featuredMedia = parseJson['jetpack_featured_media_url'] ?? '';
    // _featuredMedia = 'https://res.cloudinary.com/dz3huxbpc/image/upload/v1709115488/watsapp/Kenya_crusade_wdvkci.jpg';//parseJson['jetpack_featured_media_url'];

    // Check if jetpack_featured_media_url is not empty before using it
    if (parseJson['jetpack_featured_media_url'] != null &&
        parseJson['jetpack_featured_media_url'].isNotEmpty) {
      _featuredMedia = parseJson['jetpack_featured_media_url'];
    } else {
      // Handle the case when jetpack_featured_media_url is empty
      _featuredMedia = 'https://res.cloudinary.com/dz3huxbpc/image/upload/v1709204638/watsapp/Screenshot_2024-02-29_at_13.59.11_qsji9q.png'; // Or provide a default placeholder URL
    }
    _slug = parseJson['slug'];
    _guid = Guid(parseJson['guid']);
  }

  int get id => _id;
  Title get title => _title;
  Content get content => _content;
  String get date => _date;
  Guid get guid => _guid;
  String get slug => _slug;
  String get featuredMedia =>_featuredMedia;


}

class Title{
  late String _rendered;

  Title(result){

    _rendered = result['rendered'];

  }

  String get rendered => _rendered;
}
class Content {
  late String _rendered;

  Content(result) {
    _rendered = result['rendered'];
  }

  String get rendered => _rendered;
}
class Guid{
  late String _rendered;

  Guid(result){

    _rendered = result['rendered'];

  }

  String get rendered => _rendered;
}

//   int _id;
//   String _title;
//   String _content;
//   FeaturedMedia _featuredMedia;
//   String _date;
//
//   NewsFeedModle.fromJson(Map<String,dynamic> parseJson){
//     // print(parseJson['results'].length);
//     _title = parseJson['title'];
//     _content = parseJson['content'];
//     _id = parseJson['id'];
//     _date = parseJson['date_gmt'];
//     _featuredMedia = new FeaturedMedia(parseJson['featured_image']);
//   }
//
//   int get id => _id;
//   String get title => _title;
//   String get content => _content;
//   String get date => _date;
//  // FeaturedMedia get featured_image => _featuredMedia;
//
// }
//
// class FeaturedMedia {
//   // String _thumbnail;
//   // String _mediam;
//      String _large;
//
//   FeaturedMedia(result) {
//     // _thumbnail = result['thumbnail'];
//      _large = result['large'];
//     // _mediam = result['mediam'];
//   }
//
//   // String get thumbnail => _thumbnail;
//
//    String get large => _large;
//   //
//   // String get mediam => _mediam;

//}