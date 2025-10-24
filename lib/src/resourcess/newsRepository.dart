import 'dart:async';
import 'news_api_provider.dart';
import '../models/news_feed_model.dart';


 class NewsRepository{
   
   final newsFeedApiProvider = NewsFeedApiProvider();

   Future<List<NewsFeedModle>> fetchAllNewsFeeds() =>
       newsFeedApiProvider.fetchNewsFeedsList();
 }