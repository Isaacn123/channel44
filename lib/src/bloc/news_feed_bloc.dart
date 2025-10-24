import '../models/news_feed_model.dart';
import  'package:rxdart/rxdart.dart' ;
import '../resourcess/newsRepository.dart';

class NewsFeedBloc {
  final _repository = NewsRepository();

  final _newsfeedFetcher = PublishSubject<List<NewsFeedModle>>();

  Stream<List<NewsFeedModle>> get allNewFeeds => _newsfeedFetcher.stream;

  fetchAllFeeds() async {

    List<NewsFeedModle> newsFeedModle = await _repository.fetchAllNewsFeeds();
    _newsfeedFetcher.sink.add(newsFeedModle);
  }

  dispose(){
    _newsfeedFetcher.close();
  }

}

final bloc = NewsFeedBloc();