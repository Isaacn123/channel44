import 'package:rxdart/rxdart.dart';
import 'dart:async';
import '../models/local_model.dart';
import '../resourcess/local/local_repository.dart';


class LocalBloc {

  final _repository = new LocalNewsRepository();

  final _localnewsFeeds = PublishSubject<List<LocalModel>>();

  Stream<List<LocalModel>> get allLocalnews => _localnewsFeeds.stream;

  fetchallLocalNewsFeeds() async{

      List<LocalModel> fetchLocalData = await _repository.fetchallLocalNews();
     _localnewsFeeds.sink.add(fetchLocalData);
  }

  dispose(){
    _localnewsFeeds.close();
  }
}

final bloc_localnews = LocalBloc();