class LocalModel{


  late int _id;
  late Title _title;
  late Content _content;
  late String _featuredMedia;
  late String _date;
  late String _slug;
  late Guid _guid;

  LocalModel.fromJson(Map<String,dynamic> parseJson){
    // print(parseJson['results'].length);
    _title = Title(parseJson['title']);
    _content = Content(parseJson['content']);
    _id = parseJson['id'];
    _date = parseJson['date_gmt'];
    _featuredMedia = parseJson['jetpack_featured_media_url'];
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