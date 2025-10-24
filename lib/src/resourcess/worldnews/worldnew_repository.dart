import 'dart:async';
import '../worldnews/worldnews_api_provider.dart';
import '../../models/world_news_model.dart';

class WorldnewsRespository {

  final _worldNewsApiProvider = WorldnewsApiProvider();

  Future<List<WorldNewsModel>> fetchAllWorldFeeds() => _worldNewsApiProvider.fetchAllWorldNewsList();

}