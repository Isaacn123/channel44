
class WorldNewsModel{

  late int _id;
  late Title _title;
  late Content _content;
  late String _date;
  late String _slug;
  late Guid _guid;
  late String _featured_media_url;

  WorldNewsModel.fromJson(Map<String,dynamic> parsedJson) {
    _id = parsedJson['id'];
    _content = Content(parsedJson['content']);
    _date = parsedJson ['date'];
    _slug = parsedJson['slug'];
    _guid = Guid(parsedJson['guid']);
    _title = Title(parsedJson['title']);
    _featured_media_url = parsedJson['jetpack_featured_media_url'];


  }
  int get id => _id;
  Title get title => _title;
  Content get content => _content;
  String get date => _date;
  String get slug => _slug;
  Guid get guid => _guid;
  String get  featured_media_url => _featured_media_url;

}

class Title {
  late String _rendered;

  Title(result) {
  _rendered = result['rendered'];
  }

  String get rendered => _rendered;
}

class Guid {
  late String _rendered;

  Guid(result) {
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

